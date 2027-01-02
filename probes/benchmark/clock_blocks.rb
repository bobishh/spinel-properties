# targets: Benchmark.benchmark Benchmark.bm Benchmark.bmbm Benchmark.measure Benchmark.ms Benchmark.realtime Benchmark::Job#item Benchmark::Job#list Benchmark::Job#report Benchmark::Job#width Benchmark::Report#format Benchmark::Report#item Benchmark::Report#list Benchmark::Report#report Benchmark::Report#width
require "benchmark"
require "stringio"
events=[]
p [Benchmark.ms { events << :ms }>=0, Benchmark.realtime { events << :real }>=0, Benchmark.measure("test") { events << :test }.label]
job=Benchmark::Job.new(2)
job.item("first") { events << :item }
job.report("next") { events << :report }
p [job.list.map(&:first),job.width]
saved=$stdout
begin
  $stdout=StringIO.new
  Benchmark.benchmark do |r|
    r.item("i") { events << :i }
    r.report("r") { events << :r }
    events << [r.list.map(&:label),r.width,r.format.class]
  end
  Benchmark.bm { |r| r.report("bm") { events << :bm } }
  Benchmark.bmbm { |r| r.report("twice") { events << :twice } }
ensure
  $stdout=saved
end
p events
