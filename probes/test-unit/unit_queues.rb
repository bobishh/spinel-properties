# targets: Test::Unit::TestSuiteThreadRunner#run Test::Unit::TestSuiteProcessRunner#run
require "test/unit/autorunner"
require "test/unit/worker-context"

unit = Test::Unit
unit::AutoRunner.need_auto_run = false
example = Struct.new(:name)
nested = unit::TestSuite.new("inner")
nested << example.new("second")
suite = unit::TestSuite.new("sample")
suite << example.new("first") << nested
report = proc { |event| p [:event, event] }

# The instance methods populate queues. No dispatch or worker is needed.
jobs = []
threads = unit::TestThreadRunContext.new(unit::TestSuiteThreadRunner, jobs)
worker = unit::WorkerContext.new(1, threads, nil)
unit::TestSuiteThreadRunner.new(suite).run(worker, &report)
p [:queued, threads.progress_block.equal?(report), jobs.map(&:class), threads.parallel_unsafe_tests.size]

processes = unit::TestProcessRunContext.new(unit::TestSuiteProcessRunner)
worker = unit::WorkerContext.new(1, processes, nil)
unit::TestSuiteProcessRunner.new(suite).run(worker, &report)
p [:names, processes.progress_block.equal?(report), processes.test_names]
