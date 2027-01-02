# targets: Test::Unit::TestSuite#<< Test::Unit::TestSuite#== Test::Unit::TestSuite#delete Test::Unit::TestSuite#delete_tests Test::Unit::TestSuite#elapsed_time Test::Unit::TestSuite#empty? Test::Unit::TestSuite#find Test::Unit::TestSuite#have_fixture? Test::Unit::TestSuite#name Test::Unit::TestSuite#parallel_safe? Test::Unit::TestSuite#passed? Test::Unit::TestSuite#priority Test::Unit::TestSuite#priority= Test::Unit::TestSuite#run Test::Unit::TestSuite#size Test::Unit::TestSuite#start_time Test::Unit::TestSuite#test_case Test::Unit::TestSuite#tests Test::Unit::TestSuite#to_s Test::Unit::TestSuiteRunner#run Test::Unit::TestSuiteRunner.n_workers Test::Unit::TestSuiteRunner.n_workers= Test::Unit::TestSuiteRunner.run_all_tests Test::Unit::TestSuiteCreator#create Test::Unit::TestSuiteCreator.test_method?
require "test/unit/testcase"
require "test/unit/testresult"
require "test/unit/worker-context"
u = Test::Unit
class FixtureSuiteCase < Test::Unit::TestCase
  def probe
    assert(true)
  end
end
s = u::TestSuite.new("outer")
nested = u::TestSuite.new("inner", FixtureSuiteCase)
one = FixtureSuiteCase.new("probe")
p [:empty, s.name, s.empty?, s.start_time, s.elapsed_time, s == u::TestSuite.new("outer")]
s.priority = 2
nested << one
s << nested
p [:nested, s.size, s.tests.size, s.find("inner").equal?(nested), s.find("absent"), s.to_s, s.priority, nested.test_case, nested.have_fixture?, s.parallel_safe?]
p [:creator, u::TestSuiteCreator.test_method?(FixtureSuiteCase, "test_match"), u::TestSuiteCreator.new(FixtureSuiteCase).create.size]
s.delete(nested)
s << nested
s.delete_tests([nested])
p [:removed, s.size]
r = u::TestSuiteRunner
r.n_workers = 1
result = u::TestResult.new
r.run_all_tests(result,{}) do |ctx|
  worker = u::WorkerContext.new(1, ctx, result)
  events = []
  s.run(worker) { |event,*| events << event }
  r.new(s).run(worker) { |event,*| events << event }
  p [:events, r.n_workers, events, s.start_time.is_a?(Time), s.elapsed_time >= 0, s.passed?]
end
