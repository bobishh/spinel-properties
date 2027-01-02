# targets: Test::Unit::Assertions#add_assertion Test::Unit::Assertions#assert Test::Unit::Assertions#assert_alias_method Test::Unit::Assertions#assert_all Test::Unit::Assertions#assert_all? Test::Unit::Assertions#assert_block Test::Unit::Assertions#assert_boolean Test::Unit::Assertions#assert_compare Test::Unit::Assertions#assert_const_defined Test::Unit::Assertions#assert_empty
require "test/unit/assertions"
t = Object.new.extend(Test::Unit::Assertions)
token = Object.new
begin
  value = t.add_assertion()
  p [:add_assertion, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:add_assertion, 0, :raised, e.class]
end
begin
  value = t.assert(true)
  p [:assert, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert, 0, :raised, e.class]
end
begin
  value = t.assert(false)
  p [:assert, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert, 1, :raised, e.class]
end
begin
  value = t.assert_alias_method([], :length, :size)
  p [:assert_alias_method, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_alias_method, 0, :raised, e.class]
end
begin
  value = t.assert_alias_method([], :length, :first)
  p [:assert_alias_method, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_alias_method, 1, :raised, e.class]
end
begin
  value = t.assert_all([2,4]) { _1.even? }
  p [:assert_all, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_all, 0, :raised, e.class]
end
begin
  value = t.assert_all([1]) { _1.even? }
  p [:assert_all, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_all, 1, :raised, e.class]
end
begin
  value = t.assert_all?([2,4]) { _1.even? }
  p [:assert_all?, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_all?, 0, :raised, e.class]
end
begin
  value = t.assert_all?([1]) { _1.even? }
  p [:assert_all?, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_all?, 1, :raised, e.class]
end
begin
  value = t.assert_block() { true }
  p [:assert_block, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_block, 0, :raised, e.class]
end
begin
  value = t.assert_block() { false }
  p [:assert_block, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_block, 1, :raised, e.class]
end
begin
  value = t.assert_boolean(false)
  p [:assert_boolean, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_boolean, 0, :raised, e.class]
end
begin
  value = t.assert_boolean(nil)
  p [:assert_boolean, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_boolean, 1, :raised, e.class]
end
begin
  value = t.assert_compare(1, '<', 2)
  p [:assert_compare, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_compare, 0, :raised, e.class]
end
begin
  value = t.assert_compare(1, '>', 2)
  p [:assert_compare, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_compare, 1, :raised, e.class]
end
begin
  value = t.assert_const_defined(Object, :String)
  p [:assert_const_defined, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_const_defined, 0, :raised, e.class]
end
begin
  value = t.assert_const_defined(Object, :MissingFixture)
  p [:assert_const_defined, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_const_defined, 1, :raised, e.class]
end
begin
  value = t.assert_empty([])
  p [:assert_empty, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_empty, 0, :raised, e.class]
end
begin
  value = t.assert_empty([1])
  p [:assert_empty, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_empty, 1, :raised, e.class]
end
