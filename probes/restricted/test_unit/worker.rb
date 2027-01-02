# targets: Test::Unit::TestSuiteProcessRunner.singleton_class::Worker#main_to_worker_output Test::Unit::TestSuiteProcessRunner.singleton_class::Worker#receive Test::Unit::TestSuiteProcessRunner.singleton_class::Worker#send Test::Unit::TestSuiteProcessRunner.singleton_class::Worker#wait Test::Unit::TestSuiteProcessRunner.singleton_class::Worker#worker_to_main_input
require "rubygems"
require "stringio"
require "test/unit/test-suite-process-runner"
scope = Test::Unit::TestSuiteProcessRunner.singleton_class
raise "hidden Worker" unless scope.constants(false).include?(:Worker)
output = StringIO.new(+"".b)
input = StringIO.new(Marshal.dump([:result, 2]))
# A nonnumeric identifier fails conversion before the operating system can wait.
worker = scope::Worker.new(:no_child, output, input)
p [worker.main_to_worker_output.equal?(output), worker.worker_to_main_input.equal?(input)]
worker.send([:run, "sample"])
output.rewind
p Marshal.load(output)
p worker.receive
begin
  worker.receive
rescue EOFError => e
  p e.class
end
begin
  worker.wait # outcome TypeError
  raise "invalid identifier accepted"
rescue TypeError => e
  raise unless e.message.include?("Symbol") && e.message.include?("Integer")
  p [e.class, output.closed?, input.closed?]
end
