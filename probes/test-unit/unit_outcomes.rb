# targets: Test::Unit::TestCaseNotificationSupport#notify Test::Unit::TestCaseOmissionSupport#omit Test::Unit::TestCaseOmissionSupport#omit_if Test::Unit::TestCaseOmissionSupport#omit_unless Test::Unit::TestCasePendingSupport#pend Test::Unit::FailureHandler#add_failure
require "test/unit/testcase"
require "test/unit/testresult"
require "test/unit/worker-context"
class LocalOutcomes < Test::Unit::TestCase
  def note
    notify("recorded")
  end
  def pending_case
    pend("later")
  end
  def skip_case
    omit_if(false, "not yet")
    omit_unless(true, "not yet")
    omit("skip")
  end
  def failed_case
    add_failure("failure", ["fixture.rb:3"])
  end
end
["note", "pending_case", "skip_case", "failed_case"].each do |name|
  result = Test::Unit::TestResult.new
  t = LocalOutcomes.new(name)
  t.run(result) { |*args| nil }
  p [name, result.faults.map(&:class), result.passed?, t.interrupted?]
end
