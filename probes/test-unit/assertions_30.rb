# targets: Test::Unit::Assertions#assert_not_kind_of Test::Unit::Assertions#assert_not_match Test::Unit::Assertions#assert_not_nil Test::Unit::Assertions#assert_not_operator Test::Unit::Assertions#assert_not_predicate Test::Unit::Assertions#assert_not_respond_to Test::Unit::Assertions#assert_not_same Test::Unit::Assertions#assert_not_send Test::Unit::Assertions#assert_nothing_raised Test::Unit::Assertions#assert_nothing_thrown
require "test/unit/assertions"
t = Object.new.extend(Test::Unit::Assertions)
token = Object.new
begin
  value = t.assert_not_kind_of(Numeric, '2')
  p [:assert_not_kind_of, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_kind_of, 0, :raised, e.class]
end
begin
  value = t.assert_not_kind_of(Numeric, 2)
  p [:assert_not_kind_of, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_kind_of, 1, :raised, e.class]
end
begin
  value = t.assert_not_match(/ab/, 'adc')
  p [:assert_not_match, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_match, 0, :raised, e.class]
end
begin
  value = t.assert_not_match(/ab/, 'abc')
  p [:assert_not_match, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_match, 1, :raised, e.class]
end
begin
  value = t.assert_not_nil(false)
  p [:assert_not_nil, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_nil, 0, :raised, e.class]
end
begin
  value = t.assert_not_nil(nil)
  p [:assert_not_nil, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_nil, 1, :raised, e.class]
end
begin
  value = t.assert_not_operator(2, :<, 1)
  p [:assert_not_operator, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_operator, 0, :raised, e.class]
end
begin
  value = t.assert_not_operator(1, :<, 2)
  p [:assert_not_operator, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_operator, 1, :raised, e.class]
end
begin
  value = t.assert_not_predicate([1], :empty?)
  p [:assert_not_predicate, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_predicate, 0, :raised, e.class]
end
begin
  value = t.assert_not_predicate([], :empty?)
  p [:assert_not_predicate, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_predicate, 1, :raised, e.class]
end
begin
  value = t.assert_not_respond_to([], :missing_probe)
  p [:assert_not_respond_to, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_respond_to, 0, :raised, e.class]
end
begin
  value = t.assert_not_respond_to([], :size)
  p [:assert_not_respond_to, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_respond_to, 1, :raised, e.class]
end
begin
  value = t.assert_not_same(token, token.dup)
  p [:assert_not_same, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_same, 0, :raised, e.class]
end
begin
  value = t.assert_not_same(token, token)
  p [:assert_not_same, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_same, 1, :raised, e.class]
end
begin
  value = t.assert_not_send([[1], :include?, 2])
  p [:assert_not_send, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_send, 0, :raised, e.class]
end
begin
  value = t.assert_not_send([[1], :include?, 1])
  p [:assert_not_send, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_not_send, 1, :raised, e.class]
end
begin
  value = t.assert_nothing_raised() { 2 }
  p [:assert_nothing_raised, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_nothing_raised, 0, :raised, e.class]
end
begin
  value = t.assert_nothing_raised() { raise 'bad' }
  p [:assert_nothing_raised, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_nothing_raised, 1, :raised, e.class]
end
begin
  value = t.assert_nothing_thrown() { 2 }
  p [:assert_nothing_thrown, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_nothing_thrown, 0, :raised, e.class]
end
begin
  value = t.assert_nothing_thrown() { throw :done }
  p [:assert_nothing_thrown, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_nothing_thrown, 1, :raised, e.class]
end
