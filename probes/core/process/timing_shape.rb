# targets: Process.clock_getres Process.clock_gettime Process.pid Process.ppid Process.times
id=Process::CLOCK_MONOTONIC
a=Process.clock_gettime(id,:nanosecond)
b=Process.clock_gettime(id,:nanosecond)
p [a.is_a?(Integer), b>=a,Process.clock_getres(id,:nanosecond)>0]
p [Process.pid>0,Process.ppid>=0,Process.pid!=Process.ppid,Process.times.is_a?(Process::Tms)]
begin
  Process.clock_gettime(id,:unknown_probe)
rescue ArgumentError => e
  p e.class
end
