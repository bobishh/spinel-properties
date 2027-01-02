# targets: Test::Unit::TestCase#== Test::Unit::TestCase#add_pass Test::Unit::TestCase#assign_test_data Test::Unit::TestCase#cleanup Test::Unit::TestCase#data Test::Unit::TestCase#data_label Test::Unit::TestCase#default_test Test::Unit::TestCase#description Test::Unit::TestCase#elapsed_time Test::Unit::TestCase#interrupted? Test::Unit::TestCase#local_name Test::Unit::TestCase#marshal_dump Test::Unit::TestCase#method_name Test::Unit::TestCase#name Test::Unit::TestCase#passed? Test::Unit::TestCase#problem_occurred Test::Unit::TestCase#run Test::Unit::TestCase#runner_class Test::Unit::TestCase#setup Test::Unit::TestCase#size Test::Unit::TestCase#start_time Test::Unit::TestCase#teardown Test::Unit::TestCase#to_s Test::Unit::TestCase#valid? Test::Unit::TestCase#worker_id Test::Unit::TestCase.added_method_names Test::Unit::TestCase.description Test::Unit::TestCase.find_locations Test::Unit::TestCase.include Test::Unit::TestCase.inherited Test::Unit::TestCase.method_added Test::Unit::TestCase.parallel_safe? Test::Unit::TestCase.ractor Test::Unit::TestCase.shutdown Test::Unit::TestCase.startup Test::Unit::TestCase.sub_test_case Test::Unit::TestCase.suite Test::Unit::TestCase.test Test::Unit::TestCase.test_defined? Test::Unit::TestCase.test_order Test::Unit::TestCase.test_order= Test::Unit::TestCase.worker_id Test::Unit::TestCase.worker_id= Test::Unit::TestCase#marshal_load
require "test/unit/testcase"
require "test/unit/testresult"
require "test/unit/worker-context"
module SampleMixin; end
class LocalCase < Test::Unit::TestCase
  include SampleMixin
  def probe
    assert(true)
    add_pass
  end
end
u = Test::Unit
c = LocalCase
p [:methods, c.added_method_names.include?("probe"), c.test_defined?(method_name: "probe"), c.find_locations(method_name: "absent").size]
c.test_order = :alphabetic
c.worker_id = 2
c.description("local", :probe)
p [:suite, c.test_order, c.parallel_safe?, c.worker_id, c.suite.size, c.startup, c.shutdown]
p [:nested, c.sub_test_case("Nested") { }.superclass == c]
begin
  c.test(nil) {}
rescue ArgumentError => e
  p [:missing, e.class]
end
x = c.new("probe")
p [:initial, x.method_name, x.name, x.local_name, x.size, x.inspect.class, x.to_s, x == c.new("probe"), x.valid?, x.description]
p [:phases, x.setup, x.cleanup, x.teardown]
result = u::TestResult.new
events = []
x.run(u::WorkerContext.new(3, u::TestRunContext.new(u::TestSuiteRunner), result)) { |event,*| events << event }
p [:passed, x.passed?, x.interrupted?, x.worker_id, x.runner_class, result.pass_count, x.start_time.class, x.elapsed_time >= 0, events.size]
x.assign_test_data("sample", false)
x.problem_occurred
p [:data, x.data, x.data_label, x.passed?]
copy = c.new("absent")
copy.marshal_load(x.marshal_dump)
p [:copy, copy.method_name, copy.data_label]
begin
  x.default_test
rescue u::AssertionFailedError => e
  p [:default, e.class]
end
c.ractor
p [:metadata, c.current_attribute(:ractor)[:value]]
