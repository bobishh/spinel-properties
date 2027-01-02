# targets: Test::Unit::Assertions#assert_equal Test::Unit::Assertions#assert_fail_assertion Test::Unit::Assertions#assert_false Test::Unit::Assertions#assert_in_delta Test::Unit::Assertions#assert_in_epsilon Test::Unit::Assertions#assert_include Test::Unit::Assertions#assert_includes Test::Unit::Assertions#assert_instance_of Test::Unit::Assertions#assert_kind_of Test::Unit::Assertions#assert_match
require "test/unit/assertions"
t = Object.new.extend(Test::Unit::Assertions)
token = Object.new
begin
  value = t.assert_equal(1, 1)
  p [:assert_equal, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_equal, 0, :raised, e.class]
end
begin
  value = t.assert_equal(1, 2)
  p [:assert_equal, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_equal, 1, :raised, e.class]
end
begin
  value = t.assert_fail_assertion() { t.flunk }
  p [:assert_fail_assertion, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_fail_assertion, 0, :raised, e.class]
end
begin
  value = t.assert_fail_assertion() { 1 }
  p [:assert_fail_assertion, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_fail_assertion, 1, :raised, e.class]
end
begin
  value = t.assert_false(false)
  p [:assert_false, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_false, 0, :raised, e.class]
end
begin
  value = t.assert_false(nil)
  p [:assert_false, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_false, 1, :raised, e.class]
end
begin
  value = t.assert_in_delta(1.0, 1.1, 0.2)
  p [:assert_in_delta, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_in_delta, 0, :raised, e.class]
end
begin
  value = t.assert_in_delta(1.0, 1.3, 0.2)
  p [:assert_in_delta, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_in_delta, 1, :raised, e.class]
end
begin
  value = t.assert_in_epsilon(10.0, 10.1, 0.02)
  p [:assert_in_epsilon, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_in_epsilon, 0, :raised, e.class]
end
begin
  value = t.assert_in_epsilon(10.0, 11.0, 0.02)
  p [:assert_in_epsilon, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_in_epsilon, 1, :raised, e.class]
end
begin
  value = t.assert_include([false], false)
  p [:assert_include, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_include, 0, :raised, e.class]
end
begin
  value = t.assert_include([], false)
  p [:assert_include, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_include, 1, :raised, e.class]
end
begin
  value = t.assert_includes([false], false)
  p [:assert_includes, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_includes, 0, :raised, e.class]
end
begin
  value = t.assert_includes([], false)
  p [:assert_includes, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_includes, 1, :raised, e.class]
end
begin
  value = t.assert_instance_of(String, 'x')
  p [:assert_instance_of, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_instance_of, 0, :raised, e.class]
end
begin
  value = t.assert_instance_of(String, 3)
  p [:assert_instance_of, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_instance_of, 1, :raised, e.class]
end
begin
  value = t.assert_kind_of(Numeric, 2)
  p [:assert_kind_of, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_kind_of, 0, :raised, e.class]
end
begin
  value = t.assert_kind_of(Numeric, '2')
  p [:assert_kind_of, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_kind_of, 1, :raised, e.class]
end
begin
  value = t.assert_match(/ab/, 'abc')
  p [:assert_match, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_match, 0, :raised, e.class]
end
begin
  value = t.assert_match(/ab/, 'adc')
  p [:assert_match, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_match, 1, :raised, e.class]
end
