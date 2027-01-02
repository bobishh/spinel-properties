# targets: Minitest::Assertions#_synchronize Minitest::Assertions#assert Minitest::Assertions#assert_empty Minitest::Assertions#assert_equal Minitest::Assertions#assert_in_delta Minitest::Assertions#assert_in_epsilon Minitest::Assertions#assert_includes Minitest::Assertions#assert_instance_of Minitest::Assertions#assert_kind_of Minitest::Assertions#assert_match
require "minitest"
require "stringio"
Minitest::Assertions.diff = nil
t = Minitest::Test.new("sample")
token = Object.new
begin
  value = t._synchronize() { :done }
  p [:_synchronize, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:_synchronize, 0, :raised, e.class]
end
begin
  value = t.assert(true)
  p [:assert, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert, 0, :raised, e.class]
end
begin
  value = t.assert(false)
  p [:assert, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert, 1, :raised, e.class]
end
begin
  value = t.assert_empty([])
  p [:assert_empty, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_empty, 0, :raised, e.class]
end
begin
  value = t.assert_empty([1])
  p [:assert_empty, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_empty, 1, :raised, e.class]
end
begin
  value = t.assert_equal(1, 1)
  p [:assert_equal, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_equal, 0, :raised, e.class]
end
begin
  value = t.assert_equal(1, 2)
  p [:assert_equal, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_equal, 1, :raised, e.class]
end
begin
  value = t.assert_in_delta(1.0, 1.1, 0.2)
  p [:assert_in_delta, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_in_delta, 0, :raised, e.class]
end
begin
  value = t.assert_in_delta(1.0, 1.3, 0.2)
  p [:assert_in_delta, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_in_delta, 1, :raised, e.class]
end
begin
  value = t.assert_in_epsilon(10.0, 10.1, 0.02)
  p [:assert_in_epsilon, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_in_epsilon, 0, :raised, e.class]
end
begin
  value = t.assert_in_epsilon(10.0, 11.0, 0.02)
  p [:assert_in_epsilon, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_in_epsilon, 1, :raised, e.class]
end
begin
  value = t.assert_includes([false], false)
  p [:assert_includes, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_includes, 0, :raised, e.class]
end
begin
  value = t.assert_includes([], false)
  p [:assert_includes, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_includes, 1, :raised, e.class]
end
begin
  value = t.assert_instance_of(String, 'x')
  p [:assert_instance_of, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_instance_of, 0, :raised, e.class]
end
begin
  value = t.assert_instance_of(String, 3)
  p [:assert_instance_of, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_instance_of, 1, :raised, e.class]
end
begin
  value = t.assert_kind_of(Numeric, 2)
  p [:assert_kind_of, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_kind_of, 0, :raised, e.class]
end
begin
  value = t.assert_kind_of(Numeric, '2')
  p [:assert_kind_of, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_kind_of, 1, :raised, e.class]
end
begin
  value = t.assert_match(/ab/, 'abc')
  p [:assert_match, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_match, 0, :raised, e.class]
end
begin
  value = t.assert_match(/ab/, 'adc')
  p [:assert_match, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_match, 1, :raised, e.class]
end
