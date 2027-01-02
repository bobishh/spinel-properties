# targets: Test::Unit::Assertions#assert_nil Test::Unit::Assertions#assert_no_match Test::Unit::Assertions#assert_not_const_defined Test::Unit::Assertions#assert_not_empty Test::Unit::Assertions#assert_not_equal Test::Unit::Assertions#assert_not_in_delta Test::Unit::Assertions#assert_not_in_epsilon Test::Unit::Assertions#assert_not_include Test::Unit::Assertions#assert_not_includes Test::Unit::Assertions#assert_not_instance_of
require "test/unit/assertions"
t = Object.new.extend(Test::Unit::Assertions)
token = Object.new
begin
  value = t.assert_nil(nil)
  p [:assert_nil, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_nil, 0, :raised, e.class]
end
begin
  value = t.assert_nil(false)
  p [:assert_nil, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_nil, 1, :raised, e.class]
end
begin
  value = t.assert_no_match(/ab/, 'adc')
  p [:assert_no_match, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_no_match, 0, :raised, e.class]
end
begin
  value = t.assert_no_match(/ab/, 'abc')
  p [:assert_no_match, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_no_match, 1, :raised, e.class]
end
begin
  value = t.assert_not_const_defined(Object, :MissingFixture)
  p [:assert_not_const_defined, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_const_defined, 0, :raised, e.class]
end
begin
  value = t.assert_not_const_defined(Object, :String)
  p [:assert_not_const_defined, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_const_defined, 1, :raised, e.class]
end
begin
  value = t.assert_not_empty([1])
  p [:assert_not_empty, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_empty, 0, :raised, e.class]
end
begin
  value = t.assert_not_empty([])
  p [:assert_not_empty, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_empty, 1, :raised, e.class]
end
begin
  value = t.assert_not_equal(1, 2)
  p [:assert_not_equal, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_equal, 0, :raised, e.class]
end
begin
  value = t.assert_not_equal(1, 1)
  p [:assert_not_equal, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_equal, 1, :raised, e.class]
end
begin
  value = t.assert_not_in_delta(1.0, 1.3, 0.2)
  p [:assert_not_in_delta, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_in_delta, 0, :raised, e.class]
end
begin
  value = t.assert_not_in_delta(1.0, 1.1, 0.2)
  p [:assert_not_in_delta, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_in_delta, 1, :raised, e.class]
end
begin
  value = t.assert_not_in_epsilon(10.0, 11.0, 0.02)
  p [:assert_not_in_epsilon, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_in_epsilon, 0, :raised, e.class]
end
begin
  value = t.assert_not_in_epsilon(10.0, 10.1, 0.02)
  p [:assert_not_in_epsilon, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_in_epsilon, 1, :raised, e.class]
end
begin
  value = t.assert_not_include([], false)
  p [:assert_not_include, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_include, 0, :raised, e.class]
end
begin
  value = t.assert_not_include([false], false)
  p [:assert_not_include, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_include, 1, :raised, e.class]
end
begin
  value = t.assert_not_includes([], false)
  p [:assert_not_includes, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_includes, 0, :raised, e.class]
end
begin
  value = t.assert_not_includes([false], false)
  p [:assert_not_includes, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_includes, 1, :raised, e.class]
end
begin
  value = t.assert_not_instance_of(String, 3)
  p [:assert_not_instance_of, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_instance_of, 0, :raised, e.class]
end
begin
  value = t.assert_not_instance_of(String, 'x')
  p [:assert_not_instance_of, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_instance_of, 1, :raised, e.class]
end
