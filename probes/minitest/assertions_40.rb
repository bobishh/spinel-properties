# targets: Minitest::Assertions#skip
require "minitest"
require "stringio"
Minitest::Assertions.diff = nil
t = Minitest::Test.new("sample")
token = Object.new
begin
  value = t.skip('skipped')
  p [:skip, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:skip, 0, :raised, e.class]
end
