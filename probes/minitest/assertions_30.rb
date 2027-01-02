# targets: Minitest::Assertions#refute_instance_of Minitest::Assertions#refute_kind_of Minitest::Assertions#refute_match Minitest::Assertions#refute_nil Minitest::Assertions#refute_operator Minitest::Assertions#refute_path_exists Minitest::Assertions#refute_pattern Minitest::Assertions#refute_predicate Minitest::Assertions#refute_respond_to Minitest::Assertions#refute_same
require "minitest"
require "stringio"
Minitest::Assertions.diff = nil
t = Minitest::Test.new("sample")
token = Object.new
begin
  value = t.refute_instance_of(String, 3)
  p [:refute_instance_of, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_instance_of, 0, :raised, e.class]
end
begin
  value = t.refute_instance_of(String, 'x')
  p [:refute_instance_of, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_instance_of, 1, :raised, e.class]
end
begin
  value = t.refute_kind_of(Numeric, '2')
  p [:refute_kind_of, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_kind_of, 0, :raised, e.class]
end
begin
  value = t.refute_kind_of(Numeric, 2)
  p [:refute_kind_of, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_kind_of, 1, :raised, e.class]
end
begin
  value = t.refute_match(/ab/, 'adc')
  p [:refute_match, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_match, 0, :raised, e.class]
end
begin
  value = t.refute_match(/ab/, 'abc')
  p [:refute_match, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_match, 1, :raised, e.class]
end
begin
  value = t.refute_nil(false)
  p [:refute_nil, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_nil, 0, :raised, e.class]
end
begin
  value = t.refute_nil(nil)
  p [:refute_nil, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_nil, 1, :raised, e.class]
end
begin
  value = t.refute_operator(2, :<, 1)
  p [:refute_operator, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_operator, 0, :raised, e.class]
end
begin
  value = t.refute_operator(1, :<, 2)
  p [:refute_operator, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_operator, 1, :raised, e.class]
end
begin
  value = t.refute_path_exists('missing_fixture')
  p [:refute_path_exists, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_path_exists, 0, :raised, e.class]
end
begin
  value = t.refute_path_exists('.')
  p [:refute_path_exists, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_path_exists, 1, :raised, e.class]
end
begin
  value = t.refute_pattern() { [nil] => [Integer] }
  p [:refute_pattern, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_pattern, 0, :raised, e.class]
end
begin
  value = t.refute_pattern() { [1] => [Integer] }
  p [:refute_pattern, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_pattern, 1, :raised, e.class]
end
begin
  value = t.refute_predicate([1], :empty?)
  p [:refute_predicate, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_predicate, 0, :raised, e.class]
end
begin
  value = t.refute_predicate([], :empty?)
  p [:refute_predicate, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_predicate, 1, :raised, e.class]
end
begin
  value = t.refute_respond_to([], :missing_probe)
  p [:refute_respond_to, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_respond_to, 0, :raised, e.class]
end
begin
  value = t.refute_respond_to([], :size)
  p [:refute_respond_to, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_respond_to, 1, :raised, e.class]
end
begin
  value = t.refute_same(token, token.dup)
  p [:refute_same, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_same, 0, :raised, e.class]
end
begin
  value = t.refute_same(token, token)
  p [:refute_same, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:refute_same, 1, :raised, e.class]
end
