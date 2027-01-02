# targets: Test::Unit::Assertions#assert_operator Test::Unit::Assertions#assert_path_exist Test::Unit::Assertions#assert_path_not_exist Test::Unit::Assertions#assert_predicate Test::Unit::Assertions#assert_raise Test::Unit::Assertions#assert_raise_kind_of Test::Unit::Assertions#assert_raise_message Test::Unit::Assertions#assert_raise_with_message Test::Unit::Assertions#assert_raises Test::Unit::Assertions#assert_respond_to
require "test/unit/assertions"
t = Object.new.extend(Test::Unit::Assertions)
token = Object.new
begin
  value = t.assert_operator(1, :<, 2)
  p [:assert_operator, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_operator, 0, :raised, e.class]
end
begin
  value = t.assert_operator(2, :<, 1)
  p [:assert_operator, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_operator, 1, :raised, e.class]
end
begin
  value = t.assert_path_exist('.')
  p [:assert_path_exist, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_path_exist, 0, :raised, e.class]
end
begin
  value = t.assert_path_exist('missing_fixture')
  p [:assert_path_exist, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_path_exist, 1, :raised, e.class]
end
begin
  value = t.assert_path_not_exist('missing_fixture')
  p [:assert_path_not_exist, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_path_not_exist, 0, :raised, e.class]
end
begin
  value = t.assert_path_not_exist('.')
  p [:assert_path_not_exist, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_path_not_exist, 1, :raised, e.class]
end
begin
  value = t.assert_predicate([], :empty?)
  p [:assert_predicate, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_predicate, 0, :raised, e.class]
end
begin
  value = t.assert_predicate([1], :empty?)
  p [:assert_predicate, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_predicate, 1, :raised, e.class]
end
begin
  value = t.assert_raise(ArgumentError) { raise ArgumentError }
  p [:assert_raise, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_raise, 0, :raised, e.class]
end
begin
  value = t.assert_raise(ArgumentError) { 1 }
  p [:assert_raise, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_raise, 1, :raised, e.class]
end
begin
  value = t.assert_raise_kind_of(StandardError) { raise ArgumentError }
  p [:assert_raise_kind_of, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_raise_kind_of, 0, :raised, e.class]
end
begin
  value = t.assert_raise_kind_of(StandardError) { 0 }
  p [:assert_raise_kind_of, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_raise_kind_of, 1, :raised, e.class]
end
begin
  value = t.assert_raise_message('sample') { raise 'sample' }
  p [:assert_raise_message, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_raise_message, 0, :raised, e.class]
end
begin
  value = t.assert_raise_message('other') { raise 'sample' }
  p [:assert_raise_message, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_raise_message, 1, :raised, e.class]
end
begin
  value = t.assert_raise_with_message(RuntimeError, 'sample') { raise 'sample' }
  p [:assert_raise_with_message, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_raise_with_message, 0, :raised, e.class]
end
begin
  value = t.assert_raise_with_message(RuntimeError, 'other') { raise 'sample' }
  p [:assert_raise_with_message, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_raise_with_message, 1, :raised, e.class]
end
begin
  value = t.assert_raises(ArgumentError) { raise ArgumentError }
  p [:assert_raises, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_raises, 0, :raised, e.class]
end
begin
  value = t.assert_raises(ArgumentError) { 1 }
  p [:assert_raises, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_raises, 1, :raised, e.class]
end
begin
  value = t.assert_respond_to([], :size)
  p [:assert_respond_to, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_respond_to, 0, :raised, e.class]
end
begin
  value = t.assert_respond_to([], :missing_probe)
  p [:assert_respond_to, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_respond_to, 1, :raised, e.class]
end
