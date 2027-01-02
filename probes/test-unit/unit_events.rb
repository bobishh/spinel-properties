# targets: Test::Unit::TestResultFailureSupport#add_failure Test::Unit::TestResultFailureSupport#failure_count Test::Unit::TestResultFailureSupport#failure_occurred? Test::Unit::TestResultFailureSupport#failures Test::Unit::TestResultErrorSupport#add_error Test::Unit::TestResultErrorSupport#error_count Test::Unit::TestResultErrorSupport#error_occurred? Test::Unit::TestResultErrorSupport#errors Test::Unit::TestResultPendingSupport#add_pending Test::Unit::TestResultPendingSupport#pending_count Test::Unit::TestResultPendingSupport#pendings Test::Unit::TestResultOmissionSupport#add_omission Test::Unit::TestResultOmissionSupport#omission_count Test::Unit::TestResultOmissionSupport#omissions Test::Unit::TestResultNotificationSupport#add_notification Test::Unit::TestResultNotificationSupport#notification_count Test::Unit::TestResultNotificationSupport#notifications Test::Unit::SubTestResult#add_assertion Test::Unit::SubTestResult#add_error Test::Unit::SubTestResult#add_failure Test::Unit::SubTestResult#add_notification Test::Unit::SubTestResult#add_omission Test::Unit::SubTestResult#add_pass Test::Unit::SubTestResult#add_pending Test::Unit::SubTestResult#add_run Test::Unit::SubTestResult#passed? Test::Unit::SubTestResult#stop Test::Unit::SubTestResult#stop_tag Test::Unit::SubTestResult#stop_tag=
require "test/unit/testresult"
require "test/unit/sub-test-result"
u = Test::Unit
parent = u::TestResult.new
r = u::SubTestResult.new(parent)
p [:empty, r.passed?, parent.error_occurred?, parent.failure_occurred?]
r.add_run
r.add_assertion
r.add_pass
err = RuntimeError.new("err")
err.set_backtrace(["fixture.rb:1"])
r.add_error(u::Error.new("sample", err))
r.add_failure(u::Failure.new("sample", [], "bad"))
r.add_pending(u::Pending.new("sample", [], "later"))
r.add_notification(u::Notification.new("sample", [], "note"))
r.add_omission(u::Omission.new("sample", [], "skip"))
p [:state, r.passed?, parent.error_occurred?, parent.failure_occurred?, parent.run_count, parent.assertion_count, parent.pass_count]
p [:counts, parent.error_count, parent.failure_count, parent.pending_count, parent.notification_count, parent.omission_count]
p [:faults, parent.errors.first.class, parent.failures.first.class, parent.pendings.first.class, parent.notifications.first.class, parent.omissions.first.class]
parent.add_error(u::Error.new("again", err))
parent.add_failure(u::Failure.new("again", [], "bad"))
parent.add_pending(u::Pending.new("again", [], "later"))
parent.add_notification(u::Notification.new("again", [], "note"))
parent.add_omission(u::Omission.new("again", [], "skip"))
r.stop_tag = :local_stop
p [:more, parent.faults.size, catch(r.stop_tag) { r.stop; :unreachable }]
