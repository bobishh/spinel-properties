# targets: GC::Profiler.enabled? GC::Profiler.raw_data GC::Profiler.report GC::Profiler.result GC::Profiler.total_time
require "stringio"
sink = StringIO.new
p [:off, GC::Profiler.enabled?, GC::Profiler.raw_data.nil?, GC::Profiler.result.empty?, GC::Profiler.total_time >= 0]
GC::Profiler.report(sink)
p [:sink, sink.string.empty?]
