# targets: Test::Unit::AssertionFailedError#actual Test::Unit::AssertionFailedError#actual= Test::Unit::AssertionFailedError#expected Test::Unit::AssertionFailedError#expected= Test::Unit::AssertionFailedError#inspected_actual Test::Unit::AssertionFailedError#inspected_actual= Test::Unit::AssertionFailedError#inspected_expected Test::Unit::AssertionFailedError#inspected_expected= Test::Unit::AssertionFailedError#user_message Test::Unit::AssertionFailedError#user_message= Test::Unit::AssertionFailedError.debug_on_failure= Test::Unit::AssertionFailedError.debug_on_failure?
require "test/unit/assertion-failed-error"
k = Test::Unit::AssertionFailedError
k.debug_on_failure = false
e = k.new("mismatch", expected: 1, actual: 2)
p [:initial, k.debug_on_failure?, e.expected, e.actual, e.user_message]
e.actual = false
e.expected = nil
e.user_message = "empty"
e.inspected_actual = "false"
e.inspected_expected = "nil"
p [:changed, e.expected, e.actual, e.user_message, e.inspected_expected, e.inspected_actual]
