# targets: Process::Status#== Process::Status#coredump? Process::Status#exited? Process::Status#exitstatus Process::Status#inspect Process::Status#pid Process::Status#signaled? Process::Status#stopped? Process::Status#stopsig Process::Status#success? Process::Status#termsig Process::Status#to_i Process::Status#to_s
# Local Marshal fixtures for pid 42, with zero exit, exit code 3 and signal 15.
header = "\x04\x08o:\x14Process::Status\x07:\x0bstatusi".b
tail = ":\x08pidi/".b
["\x00".b, "\x02\x00\x03".b, "\x14".b].each do |raw|
  status = Marshal.load(header + raw + tail)
  p [:identity, status.pid, status.to_i, status == 0, status == status.to_i]
  p [:exit, status.exited?, status.exitstatus, status.success?, status.coredump?]
  p [:signal, status.signaled?, status.termsig, status.stopped?, status.stopsig]
  p [:text, status.inspect, status.to_s]
end
p [:empty, Process::Status.allocate.inspect]
