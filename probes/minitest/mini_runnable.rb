# targets: Minitest::Runnable#assertions Minitest::Runnable#assertions= Minitest::Runnable#failure Minitest::Runnable#failures Minitest::Runnable#failures= Minitest::Runnable#metadata Minitest::Runnable#metadata= Minitest::Runnable#metadata? Minitest::Runnable#name Minitest::Runnable#name= Minitest::Runnable#time Minitest::Runnable#time= Minitest::Runnable#time_it Minitest::Runnable#passed? Minitest::Runnable#skipped? Minitest::Runnable#result_code Minitest::Runnable#run Minitest::Runnable.runnable_methods Minitest::Runnable.run_order Minitest.clock_time
require "minitest"
t = Minitest::Runnable.new("first")
p [:initial, t.name, t.assertions, t.failures, t.failure, t.metadata?, Minitest::Runnable.run_order]
t.name = "second"
t.failures = [Minitest::Assertion.new("bad")]
t.assertions = 2
t.metadata = {x: 3}
t.time_it { :done }
p [:timed, t.time >= 0, Minitest.clock_time.is_a?(Numeric)]
t.time = 0.5
p [:changed, t.name, t.assertions, t.failure.message, t.metadata, t.metadata?, t.time]
[:passed?, :skipped?, :result_code, :run].each do |m|
  begin
    t.public_send(m)
  rescue NotImplementedError => e
    p [m, e.class]
  end
end
begin
  Minitest::Runnable.runnable_methods
rescue NotImplementedError => e
  p [:abstract, e.class]
end
