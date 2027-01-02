# targets: Test::Unit::TestSuiteThreadRunner.run_all_tests
require "test/unit/testsuite"
require "test/unit/test-suite-thread-runner"
suite = Test::Unit::TestSuite.new("example")
Test::Unit::TestSuiteRunner.n_workers = 1
events = []
Test::Unit::TestSuiteThreadRunner.run_all_tests(nil, test_suite: suite) do |ctx|
  ctx.progress_block = proc { |event, value| events << [event, value == suite ? :suite : value] }
  ctx.queue << proc { |tag, worker| events << [:task, worker] }
end
p events
