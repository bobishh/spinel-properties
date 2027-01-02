# targets: Minitest::Assertions#assert_throws Minitest::Assertions#capture_io Minitest::Assertions#flunk Minitest::Assertions#pass Minitest::Assertions#refute Minitest::Assertions#refute_empty Minitest::Assertions#refute_equal Minitest::Assertions#refute_in_delta Minitest::Assertions#refute_in_epsilon Minitest::Assertions#refute_includes
require "minitest"
require "stringio"
Minitest::Assertions.diff = nil
t = Minitest::Test.new("sample")
token = Object.new
begin
  value = t.assert_throws(:done) { throw :done, 4 }
  p [:assert_throws, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_throws, 0, :raised, e.class]
end
begin
  value = t.assert_throws(:done) { 1 }
  p [:assert_throws, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_throws, 1, :raised, e.class]
end
begin
  value = t.capture_io() { print 'a'; warn 'b' }
  p [:capture_io, 0, :ok, value]
rescue Minitest::Assertion => e
  p [:capture_io, 0, :raised, e.class]
end
begin
  value = t.flunk('forced')
  p [:flunk, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:flunk, 0, :raised, e.class]
end
begin
  value = t.pass()
  p [:pass, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:pass, 0, :raised, e.class]
end
begin
  value = t.refute(false)
  p [:refute, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute, 0, :raised, e.class]
end
begin
  value = t.refute(true)
  p [:refute, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute, 1, :raised, e.class]
end
begin
  value = t.refute_empty([1])
  p [:refute_empty, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_empty, 0, :raised, e.class]
end
begin
  value = t.refute_empty([])
  p [:refute_empty, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_empty, 1, :raised, e.class]
end
begin
  value = t.refute_equal(1, 2)
  p [:refute_equal, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_equal, 0, :raised, e.class]
end
begin
  value = t.refute_equal(1, 1)
  p [:refute_equal, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_equal, 1, :raised, e.class]
end
begin
  value = t.refute_in_delta(1.0, 1.3, 0.2)
  p [:refute_in_delta, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_in_delta, 0, :raised, e.class]
end
begin
  value = t.refute_in_delta(1.0, 1.1, 0.2)
  p [:refute_in_delta, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_in_delta, 1, :raised, e.class]
end
begin
  value = t.refute_in_epsilon(10.0, 11.0, 0.02)
  p [:refute_in_epsilon, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_in_epsilon, 0, :raised, e.class]
end
begin
  value = t.refute_in_epsilon(10.0, 10.1, 0.02)
  p [:refute_in_epsilon, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_in_epsilon, 1, :raised, e.class]
end
begin
  value = t.refute_includes([], false)
  p [:refute_includes, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_includes, 0, :raised, e.class]
end
begin
  value = t.refute_includes([false], false)
  p [:refute_includes, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_includes, 1, :raised, e.class]
end
