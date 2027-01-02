# targets: Minitest::UnexpectedError#backtrace Minitest::UnexpectedError#error Minitest::UnexpectedError#error= Minitest::UnexpectedError#message Minitest::UnexpectedError#result_label
require "minitest"
a = ArgumentError.new("bad option")
a.set_backtrace(["fixture.rb:1","synthetic.rb:9"])
e = Minitest::UnexpectedError.new(a)
p [:first, e.error.equal?(a), e.message, e.backtrace, e.result_label]
b = RuntimeError.new("other")
b.set_backtrace([])
e.error = b
p [:second, e.message, e.backtrace]
