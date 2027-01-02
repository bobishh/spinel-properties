# targets: Test::Unit::AutoRunner#collector= Test::Unit::AutoRunner#runner= Test::Unit::AutoRunner#gc_stress= Test::Unit::AutoRunner#run Test::Unit::AutoRunner.run Test::Unit::AutoRunner::StopOnFailureListener#attach_to_mediator Test::Unit::AutoRunner::GCStressListener#attach_to_mediator
require "test/unit/autorunner"
require "test/unit/testresult"

class OfflineRunner < Test::Unit::AutoRunner
  private

  def load_global_config
  end
end

class LocalReport
  def self.run(suite, options)
    p [:inputs, suite, options[:base_directory], options[:listeners].map(&:class)]
    new
  end

  def passed?
    true
  end
end

class EventRecorder
  attr_reader :callbacks

  def initialize
    @callbacks = {}
  end

  def add_listener(event, &block)
    @callbacks[event] = block
  end
end

runner = Test::Unit::AutoRunner
runner.need_auto_run = false
r = OfflineRunner.new(false)
r.collector = proc { |c| nil }
p [:no_suite, r.run]
r.collector = proc { |c| [] }
p [:empty, r.run]
r.collector = proc { |c| [:sample] }
r.runner = proc { |c| LocalReport }
r.stop_on_failure = true
r.gc_stress = true
p [:configured, r.run]
ok = OfflineRunner.run(true, "sample", []) do |config|
  config.collector = proc { |c| [:local] }
  config.runner = proc { |c| LocalReport }
end
p [:class_run, ok, runner.need_auto_run?]

recorder = EventRecorder.new
runner::StopOnFailureListener.new.attach_to_mediator(recorder)
runner::GCStressListener.new.attach_to_mediator(recorder)
p [:subscriptions, recorder.callbacks.keys]
# Exercise only the result callback. The two GC callbacks stay dormant.
result = Struct.new(:passed?, :stopped) do
  def stop
    self.stopped = true
  end
end
[true, false].each do |success|
  sample = result.new(success, false)
  recorder.callbacks.fetch(Test::Unit::TestResult::FINISHED).call(sample)
  p [:stopped, success, sample.stopped]
end
