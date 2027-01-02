# targets: Minitest::Parallel::Executor#<< Minitest::Parallel::Executor#start Minitest::Parallel::Executor#size Minitest::Parallel::Executor#shutdown Minitest::Test.parallelize_me! Minitest::Parallel::Test#_synchronize Minitest::Parallel::Test::ClassMethods#run Minitest::Parallel::Test::ClassMethods#run_order
require "minitest"
executor = Minitest::Parallel::Executor.new(0)
Minitest.parallel_executor = executor
class FixtureQueue < Minitest::Test
  parallelize_me!
end
p [:empty, executor.size, executor.start.empty?, FixtureQueue.run_order]
t = FixtureQueue.new("sample")
p [:locked, t._synchronize { :ok }]
q = executor << [:synthetic]
FixtureQueue.run(FixtureQueue,"sample",Minitest::AbstractReporter.new)
p [:queued, q.size, q.pop(true), q.pop(true).first, executor.shutdown.empty?]
