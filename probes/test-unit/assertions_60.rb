# targets: Test::Unit::Assertions#refute_in_delta Test::Unit::Assertions#refute_in_epsilon Test::Unit::Assertions#refute_includes Test::Unit::Assertions#refute_instance_of Test::Unit::Assertions#refute_kind_of Test::Unit::Assertions#refute_match Test::Unit::Assertions#refute_nil Test::Unit::Assertions#refute_operator Test::Unit::Assertions#refute_predicate Test::Unit::Assertions#refute_respond_to
require "test/unit/assertions"
t = Object.new.extend(Test::Unit::Assertions)
token = Object.new
begin
  value = t.refute_in_delta(1.0, 1.3, 0.2)
  p [:refute_in_delta, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_in_delta, 0, :raised, e.class]
end
begin
  value = t.refute_in_delta(1.0, 1.1, 0.2)
  p [:refute_in_delta, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_in_delta, 1, :raised, e.class]
end
begin
  value = t.refute_in_epsilon(10.0, 11.0, 0.02)
  p [:refute_in_epsilon, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_in_epsilon, 0, :raised, e.class]
end
begin
  value = t.refute_in_epsilon(10.0, 10.1, 0.02)
  p [:refute_in_epsilon, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_in_epsilon, 1, :raised, e.class]
end
begin
  value = t.refute_includes([], false)
  p [:refute_includes, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_includes, 0, :raised, e.class]
end
begin
  value = t.refute_includes([false], false)
  p [:refute_includes, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_includes, 1, :raised, e.class]
end
begin
  value = t.refute_instance_of(String, 3)
  p [:refute_instance_of, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_instance_of, 0, :raised, e.class]
end
begin
  value = t.refute_instance_of(String, 'x')
  p [:refute_instance_of, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_instance_of, 1, :raised, e.class]
end
begin
  value = t.refute_kind_of(Numeric, '2')
  p [:refute_kind_of, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_kind_of, 0, :raised, e.class]
end
begin
  value = t.refute_kind_of(Numeric, 2)
  p [:refute_kind_of, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_kind_of, 1, :raised, e.class]
end
begin
  value = t.refute_match(/ab/, 'adc')
  p [:refute_match, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_match, 0, :raised, e.class]
end
begin
  value = t.refute_match(/ab/, 'abc')
  p [:refute_match, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_match, 1, :raised, e.class]
end
begin
  value = t.refute_nil(false)
  p [:refute_nil, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_nil, 0, :raised, e.class]
end
begin
  value = t.refute_nil(nil)
  p [:refute_nil, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_nil, 1, :raised, e.class]
end
begin
  value = t.refute_operator(2, :<, 1)
  p [:refute_operator, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_operator, 0, :raised, e.class]
end
begin
  value = t.refute_operator(1, :<, 2)
  p [:refute_operator, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_operator, 1, :raised, e.class]
end
begin
  value = t.refute_predicate([1], :empty?)
  p [:refute_predicate, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_predicate, 0, :raised, e.class]
end
begin
  value = t.refute_predicate([], :empty?)
  p [:refute_predicate, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_predicate, 1, :raised, e.class]
end
begin
  value = t.refute_respond_to([], :missing_probe)
  p [:refute_respond_to, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_respond_to, 0, :raised, e.class]
end
begin
  value = t.refute_respond_to([], :size)
  p [:refute_respond_to, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_respond_to, 1, :raised, e.class]
end
