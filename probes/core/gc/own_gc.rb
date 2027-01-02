# targets: GC.enable GC.disable GC.measure_total_time= GC.auto_compact= GC.start GC.compact GC#garbage_collect ObjectSpace.garbage_collect GC::Profiler.enable GC::Profiler.disable GC::Profiler.clear
old=GC.auto_compact
timed=GC.measure_total_time
begin
  GC.auto_compact=false
  GC.measure_total_time=true
  p [GC.disable,GC.disable,GC.enable,GC.enable]
  GC::Profiler.enable
  p [:active,GC::Profiler.enabled?]
  GC.start
  p ObjectSpace.garbage_collect
  o=Object.new.extend(GC)
  p o.garbage_collect
  p GC.compact.keys.sort
  GC::Profiler.clear
ensure
  GC::Profiler.disable
  GC.auto_compact=old
  GC.measure_total_time=timed
end
p [:after, GC::Profiler.enabled?,GC.auto_compact==old]
