# targets: Test::Unit::ExceptionHandler.exception_handlers Test::Unit::ExceptionHandler.included Test::Unit::ExceptionHandler::ClassMethods#exception_handler Test::Unit::ExceptionHandler::ClassMethods#exception_handlers Test::Unit::ExceptionHandler::ClassMethods#unregister_exception_handler Test::Unit::ErrorHandler.included Test::Unit::FailureHandler.included Test::Unit::NotificationHandler.included Test::Unit::PendingHandler.included Test::Unit::OmissionHandler.included Test::Unit::TestCaseOmissionSupport.included Test::Unit::TestCaseNotificationSupport.included Test::Unit::TestCasePendingSupport.included
require "test/unit/testcase"
class HandlerFixture < Test::Unit::TestCase; end
u = Test::Unit
c = HandlerFixture
u::ExceptionHandler.included(c)
c.exception_handler(:custom_probe)
p [:enabled, c.exception_handlers.map(&:to_s).include?("custom_probe"), c.exception_handlers.equal?(u::ExceptionHandler.exception_handlers)]
c.unregister_exception_handler(:custom_probe)
p [:removed, c.exception_handlers.map(&:to_s).include?("custom_probe")]
u::ErrorHandler.included(c)
u::FailureHandler.included(c)
u::NotificationHandler.included(c)
u::PendingHandler.included(c)
u::OmissionHandler.included(c)
u::TestCaseOmissionSupport.included(c)
u::TestCaseNotificationSupport.included(c)
u::TestCasePendingSupport.included(c)
p [:registered, c.exception_handlers.map(&:to_s).grep(/handle_/).uniq.sort]
