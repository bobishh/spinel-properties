# targets: Minitest::BenchSpec.bench Minitest::BenchSpec.bench_performance_constant Minitest::BenchSpec.bench_performance_exponential Minitest::BenchSpec.bench_performance_linear Minitest::BenchSpec.bench_performance_logarithmic Minitest::BenchSpec.bench_performance_power Minitest::BenchSpec.bench_range Minitest::Benchmark#assert_performance Minitest::Benchmark#assert_performance_constant Minitest::Benchmark#assert_performance_exponential Minitest::Benchmark#assert_performance_linear Minitest::Benchmark#assert_performance_logarithmic Minitest::Benchmark#assert_performance_power Minitest::Benchmark#fit_error Minitest::Benchmark#fit_exponential Minitest::Benchmark#fit_linear Minitest::Benchmark#fit_logarithmic Minitest::Benchmark#fit_power Minitest::Benchmark#io Minitest::Benchmark#sigma Minitest::Benchmark#validation_for_fit Minitest::Benchmark.bench_exp Minitest::Benchmark.bench_linear Minitest::Benchmark.bench_range Minitest::Benchmark.io Minitest::Benchmark.run Minitest::Benchmark.runnable_methods
require "minitest/benchmark"
require "stringio"
class TimedExample < Minitest::Benchmark
  def self.bench_range
    [1,2,3,4]
  end
end
def Minitest.clock_time
  @elapsed ||= 0.0
end
def Minitest.advance(t)
  @elapsed = clock_time + t
end
clock=TimedExample
bench=Minitest::Benchmark
p [bench.bench_range,bench.bench_exp(1,27,3),bench.bench_linear(3,1),bench.bench_linear(0,5,2)]
sink=StringIO.new
begin
  clock.run(Minitest::Reporter.new(sink))
rescue ArgumentError => e
  p e.class
end
b=clock.new("work")
p [clock.io==sink,b.io==sink,clock.runnable_methods]
p [b.sigma([1,3]){|x| x*x},b.fit_error([[1,2],[2,4]]){|x|2*x}]
xs=[1,2,3,4]
p [b.fit_linear(xs,xs),b.fit_power(xs,xs).last.round(4),b.fit_logarithmic(xs,xs).last.round(4),b.fit_exponential(xs,xs).last.round(4)]
p b.validation_for_fit(:linear,0.9).call(xs,xs)
p b.assert_performance(->(x,y){x==y}) { |n| Minitest.advance(n) }
p b.assert_performance_constant { Minitest.advance(1) }.take(2)
p b.assert_performance_linear { |n| Minitest.advance(n) }.last.round(4)
p b.assert_performance_power { |n| Minitest.advance(n*n) }.last.round(4)
p b.assert_performance_logarithmic { |n| Minitest.advance(1+Math.log(n)) }.last.round(4)
p b.assert_performance_exponential { |n| Minitest.advance(2**n) }.last.round(4)
spec=Class.new(Minitest::BenchSpec)
spec.bench_range { [1,2,3] }
spec.bench("count") { 1 }
spec.bench_performance_linear("line") { |n| n }
spec.bench_performance_power("power") { |n| n*n }
spec.bench_performance_constant("fixed") { 1 }
spec.bench_performance_exponential("exp") { |n| 2**n }
spec.bench_performance_logarithmic("log") { |n| Math.log(n) }
p [spec.runnable_methods.sort,spec.bench_range]
