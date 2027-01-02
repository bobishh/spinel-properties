# targets: Minitest::Test#capture_exceptions Minitest::Test#neuter_exception Minitest::Test#new_exception Minitest::Test#sanitize_exception Minitest::Assertion#error Minitest::Assertion#location Minitest::Assertion#result_code Minitest::Assertion#result_label Minitest::Skip#result_label Minitest::UnexpectedWarning#result_label
require "minitest"
t = Minitest::Test.new("sample")
t.capture_exceptions { raise ArgumentError, "bad" }
p [:captured, t.failure.class, t.failure.error.class]
e = t.new_exception(RuntimeError, "bad", ["fixture.rb:4"])
p [:sanitized, t.sanitize_exception(e).equal?(e), t.neuter_exception(e).message]
[Minitest::Assertion, Minitest::Skip, Minitest::UnexpectedWarning].each do |c|
  err = c.new("message")
  err.set_backtrace(["fixture.rb:7"])
  p [c, err.error.class, err.location, err.result_code, err.result_label]
end
