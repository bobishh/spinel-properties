# targets: GC.auto_compact GC.config GC.count GC.latest_compact_info GC.latest_gc_info GC.measure_total_time GC.stat GC.stat_heap GC.stress GC.total_time
p [:enabled, GC.auto_compact, GC.measure_total_time, GC.stress]
p [:state, GC.config.class, GC.count >= 0, GC.total_time >= 0, GC.latest_compact_info.class, GC.latest_gc_info.class]
p [:memory, GC.stat(:heap_live_slots) > 0, GC.stat_heap.class]
begin
  GC.stat(:unknown_probe)
rescue ArgumentError => e
  p [:missing, e.class]
end
