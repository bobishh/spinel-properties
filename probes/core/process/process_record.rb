# targets: Process::Tms#cstime Process::Tms#cstime= Process::Tms#cutime Process::Tms#cutime= Process::Tms#stime Process::Tms#stime= Process::Tms#utime Process::Tms#utime= Process::Tms.[] Process::Tms.inspect Process::Tms.keyword_init? Process::Tms.members Process::Tms.new
r = Process::Tms.new(1, 2)
p [:metadata, Process::Tms.members, Process::Tms.inspect, Process::Tms.keyword_init?]
p [:initial, r.utime, r.stime, r.cutime, r.cstime]
r.utime = 0
r.stime = 1
r.cutime = 2
r.cstime = 3
p [:changed, r.values, r == Process::Tms[0, 1, 2, 3]]
begin
  Process::Tms.new(1, 2, 3, 4, 5)
rescue ArgumentError => e
  p [:arity, e.class]
end
