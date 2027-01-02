# targets: Process.uid Process.gid Process.euid Process.egid Process.argv0 Process.groups Process.last_status Process.maxgroups Process.getpgid Process.getpgrp Process.getpriority Process.getrlimit Process.getsid Process::UID.rid Process::UID.eid Process::GID.rid Process::GID.eid Process::UID.re_exchangeable? Process::UID.sid_available? Process::GID.re_exchangeable? Process::GID.sid_available? Process::Sys.getuid Process::Sys.geteuid Process::Sys.getgid Process::Sys.getegid Process::Sys.issetugid
p [Process.argv0.is_a?(String),Process.last_status.nil?]
p [Process.uid==Process::UID.rid,Process.gid==Process::GID.rid,Process.euid==Process::UID.eid,Process.egid==Process::GID.eid]
p [Process::Sys.getuid == Process.uid,Process::Sys.geteuid == Process.euid,Process::Sys.getgid == Process.gid,Process::Sys.getegid == Process.egid]
p [Process::UID.re_exchangeable?,Process::UID.sid_available?,Process::GID.re_exchangeable?,Process::GID.sid_available?,!!Process::Sys.issetugid]
p [Process.groups.length<=Process.maxgroups,Process.getpgrp==Process.getpgid(0),Process.getsid(0)==Process.getsid]
p [Process.getpriority(Process::PRIO_PROCESS,0).is_a?(Integer),Process.getrlimit(:NOFILE).length]
begin
  Process.getrlimit(:INVALID_LOCAL_PROBE)
rescue ArgumentError => e
  p e.class
end
