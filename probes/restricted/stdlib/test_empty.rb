# targets: Test::Unit::TestSuiteProcessRunner.run_all_tests
require "test/unit/testsuite"
require "test/unit/test-suite-process-runner"
raise "requires local queue backend" if Gem.win_platform?
suite = Test::Unit::TestSuite.new("empty")
Test::Unit::TestSuiteRunner.n_workers = 0
raise "workers enabled" unless Test::Unit::TestSuiteRunner.n_workers == 0
events = []
Test::Unit::TestSuiteProcessRunner.run_all_tests(nil, test_suite: suite) do |ctx|
  ctx.progress_block = proc { |event, value| events << [event, value == suite ? :suite : value] }
end
p events
