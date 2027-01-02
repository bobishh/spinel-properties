# targets: Process.wait Process.wait2 Process.waitpid Process.waitpid2 Process.waitall Process::Status.wait
# A fresh worker has no child processes.
[ :wait, :wait2, :waitpid, :waitpid2 ].each do |name|
  begin
    result=Process.public_send(name,-1,Process::WNOHANG)
    p [name,result.nil?]
  rescue Errno::ECHILD => error
    p [name,error.class]
  end
end
p [:all,Process.waitall]
begin
  s = Process::Status.wait(-1,Process::WNOHANG)
  p [:status,s.class,s&.pid,s&.exitstatus]
rescue Errno::ECHILD => error
  p [:status,error.class]
end
