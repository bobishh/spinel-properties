use anyhow::{Context, Result, bail, ensure};
use std::io::{BufRead, BufReader, Write};
use std::path::Path;
use std::process::{Child, Command, Stdio};
use std::sync::mpsc::{Receiver, RecvTimeoutError, sync_channel};
use std::time::{Duration, Instant};
use wait_timeout::ChildExt;

const WORKER_TIMEOUT: Duration = Duration::from_secs(10);

pub fn prepare(spinel: &str, source: &Path, output: &Path, interpreted: bool) -> Result<Command> {
    if interpreted {
        let mut candidate = Command::new(spinel);
        candidate.arg(source);
        return Ok(candidate);
    }
    let mut child = Command::new(spinel)
        .arg(source)
        .arg("-o")
        .arg(output)
        .spawn()?;
    match child.wait_timeout(Duration::from_secs(180))? {
        Some(status) => ensure!(status.success(), "Spinel compilation failed: {status}"),
        None => {
            let _ = child.kill();
            child.wait()?;
            bail!("Spinel compilation timed out")
        }
    }
    Ok(Command::new(output))
}

// Drain stdout while writing each batch, including workers with large replies.
struct Peer {
    child: Child,
    replies: Receiver<std::io::Result<String>>,
}
impl Peer {
    fn start(command: &mut Command) -> Result<Self> {
        let mut child = command
            .env("TZ", "UTC")
            .env("RUBYOPT", "-EUTF-8")
            .env(
                "LC_ALL",
                if cfg!(target_os = "macos") {
                    "en_US.UTF-8"
                } else {
                    "C.UTF-8"
                },
            )
            .stdin(Stdio::piped())
            .stdout(Stdio::piped())
            .spawn()?;
        let out = child.stdout.take().unwrap();
        let (tx, replies) = sync_channel(64);
        std::thread::spawn(move || {
            let mut reader = BufReader::new(out);
            loop {
                let mut line = String::new();
                if let Err(err) = reader.read_line(&mut line) {
                    let _ = tx.send(Err(err));
                    break;
                }
                if line.is_empty() {
                    break;
                }
                if line.pop() != Some('\n') {
                    let _ = tx.send(Err(std::io::Error::new(
                        std::io::ErrorKind::UnexpectedEof,
                        "unterminated worker reply",
                    )));
                    break;
                }
                if line.ends_with('\r') {
                    line.pop();
                }
                if tx.send(Ok(line)).is_err() {
                    break;
                }
            }
        });
        Ok(Self { child, replies })
    }
    fn send(&mut self, bytes: &[u8]) -> Result<()> {
        self.child.stdin.as_mut().unwrap().write_all(bytes)?;
        Ok(())
    }
    fn read(&self) -> Result<String> {
        match self.replies.recv_timeout(WORKER_TIMEOUT) {
            Ok(reply) => Ok(reply?),
            Err(RecvTimeoutError::Disconnected) => bail!("worker exited without a reply"),
            Err(RecvTimeoutError::Timeout) => bail!("worker timed out"),
        }
    }
    fn wait_for_exit(&mut self, deadline: Instant) -> Result<()> {
        // Check the pipe first. A chatty worker can block on the bounded channel.
        let remaining = || deadline.saturating_duration_since(Instant::now());
        match self.replies.recv_timeout(remaining()) {
            Ok(Ok(_)) => bail!("extra reply after the last request"),
            Ok(Err(e)) => return Err(e.into()),
            Err(RecvTimeoutError::Timeout) => bail!("timed out waiting for stdout EOF"),
            Err(RecvTimeoutError::Disconnected) => {}
        }
        let status = self
            .child
            .wait_timeout(remaining())?
            .context("timed out waiting for exit")?;
        ensure!(status.success(), "worker failed with {status}");
        Ok(())
    }
}
impl Drop for Peer {
    fn drop(&mut self) {
        let _ = self.child.kill();
        let _ = self.child.wait();
    }
}

pub struct Workers {
    reference: Peer,
    candidate: Peer,
}
impl Workers {
    pub fn start(ruby: &str, source: &Path, candidate: &mut Command) -> Result<Self> {
        Ok(Self {
            reference: Peer::start(
                Command::new(ruby)
                    .arg("--enable-frozen-string-literal")
                    .arg(source),
            )?,
            candidate: Peer::start(candidate)?,
        })
    }
    pub fn send(&mut self, requests: &[String]) -> Result<()> {
        let mut stream = String::new();
        for input in requests {
            ensure!(
                !input.contains(['\r', '\n']),
                "Request spans multiple lines"
            );
            stream += input;
            stream.push('\n');
        }
        self.reference
            .send(stream.as_bytes())
            .context("CRuby write")?;
        self.candidate
            .send(stream.as_bytes())
            .context("Spinel write")
    }
    pub fn read(&self) -> Result<(String, String)> {
        Ok((
            self.reference.read().context("CRuby")?,
            self.candidate.read().context("Spinel")?,
        ))
    }
    pub fn finish(mut self) -> Result<()> {
        let deadline = Instant::now() + WORKER_TIMEOUT;
        drop(self.reference.child.stdin.take());
        drop(self.candidate.child.stdin.take());
        self.reference
            .wait_for_exit(deadline)
            .context("CRuby shutdown")?;
        self.candidate
            .wait_for_exit(deadline)
            .context("Spinel shutdown")
    }
}

#[cfg(test)]
impl Workers {
    pub(super) fn scripts(reference: &Path, candidate: &Path) -> Self {
        let ruby = |p: &Path| Peer::start(Command::new("ruby").arg(p)).unwrap();
        Self {
            reference: ruby(reference),
            candidate: ruby(candidate),
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    fn ruby(script: &str) -> Peer {
        Peer::start(Command::new("ruby").args(["-e", script])).unwrap()
    }
    #[test]
    fn line_protocol() {
        let mut workers = Workers {
            reference: ruby("STDOUT.sync=true; STDIN.each_line { |s| puts s }"),
            candidate: ruby("STDOUT.sync=true; STDIN.each_line { |s| puts s.upcase }"),
        };
        assert!(workers.send(&["one\ntwo".into()]).is_err());
        workers
            .send(&["".into(), "abc".into(), "σ".into()])
            .unwrap();
        assert_eq!(workers.read().unwrap(), ("".into(), "".into()));
        assert_eq!(workers.read().unwrap(), ("abc".into(), "ABC".into()));
        assert_eq!(workers.read().unwrap(), ("σ".into(), "Σ".into()));
        workers.finish().unwrap();
    }
    #[test]
    fn complete_lines_survive_a_truncated_tail_on_either_side() {
        for reference_fails in [true, false] {
            let peer = |truncated| {
                if truncated {
                    ruby(r#"print "one\r\ntwo""#)
                } else {
                    ruby(r#"print "one\ntwo\n""#)
                }
            };
            let workers = Workers {
                reference: peer(reference_fails),
                candidate: peer(!reference_fails),
            };
            assert_eq!(workers.read().unwrap(), ("one".into(), "one".into()));
            let error = format!("{:#}", workers.read().unwrap_err());
            let side = if reference_fails { "CRuby" } else { "Spinel" };
            assert!(
                error.contains(side) && error.contains("unterminated"),
                "{error}"
            );
        }
    }

    #[test]
    fn reference_failure_is_reported() {
        let workers = Workers {
            reference: ruby("STDIN.read; exit 5"),
            candidate: ruby("STDIN.read"),
        };
        let error = format!("{:#}", workers.finish().unwrap_err());
        assert!(error.contains("CRuby") && error.contains('5'), "{error}");
    }
    #[test]
    fn shutdown_bounds_both_eof_and_exit() {
        for (script, reason) in [
            ("puts 'ready'; STDOUT.flush; sleep 60", "stdout EOF"),
            (
                "puts 'ready'; STDOUT.flush; STDOUT.reopen(File::NULL, 'w'); sleep 60",
                "waiting for exit",
            ),
        ] {
            let mut peer = ruby(script);
            assert_eq!(peer.read().unwrap(), "ready");
            drop(peer.child.stdin.take());
            let deadline = Instant::now() + Duration::from_millis(500);
            let err = peer.wait_for_exit(deadline).unwrap_err();
            assert!(err.to_string().contains(reason), "{err}");
        }
    }
    #[test]
    fn eof_is_an_error() {
        assert!(ruby("exit 1").read().is_err())
    }
}
