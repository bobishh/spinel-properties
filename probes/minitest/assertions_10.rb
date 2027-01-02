# targets: Minitest::Assertions#assert_nil Minitest::Assertions#assert_operator Minitest::Assertions#assert_output Minitest::Assertions#assert_path_exists Minitest::Assertions#assert_pattern Minitest::Assertions#assert_predicate Minitest::Assertions#assert_raises Minitest::Assertions#assert_respond_to Minitest::Assertions#assert_same Minitest::Assertions#assert_silent
require "minitest"
require "stringio"
Minitest::Assertions.diff = nil
t = Minitest::Test.new("sample")
token = Object.new
begin
  value = t.assert_nil(nil)
  p [:assert_nil, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_nil, 0, :raised, e.class]
end
begin
  value = t.assert_nil(false)
  p [:assert_nil, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_nil, 1, :raised, e.class]
end
begin
  value = t.assert_operator(1, :<, 2)
  p [:assert_operator, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_operator, 0, :raised, e.class]
end
begin
  value = t.assert_operator(2, :<, 1)
  p [:assert_operator, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_operator, 1, :raised, e.class]
end
begin
  value = t.assert_output('ok', '') { print 'ok' }
  p [:assert_output, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_output, 0, :raised, e.class]
end
begin
  value = t.assert_output('missing') { print 'bad' }
  p [:assert_output, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_output, 1, :raised, e.class]
end
begin
  value = t.assert_path_exists('.')
  p [:assert_path_exists, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_path_exists, 0, :raised, e.class]
end
begin
  value = t.assert_path_exists('missing_fixture')
  p [:assert_path_exists, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_path_exists, 1, :raised, e.class]
end
begin
  value = t.assert_pattern() { [1] => [Integer] }
  p [:assert_pattern, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_pattern, 0, :raised, e.class]
end
begin
  value = t.assert_pattern() { [nil] => [Integer] }
  p [:assert_pattern, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_pattern, 1, :raised, e.class]
end
begin
  value = t.assert_predicate([], :empty?)
  p [:assert_predicate, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_predicate, 0, :raised, e.class]
end
begin
  value = t.assert_predicate([1], :empty?)
  p [:assert_predicate, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_predicate, 1, :raised, e.class]
end
begin
  value = t.assert_raises(ArgumentError) { raise ArgumentError }
  p [:assert_raises, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_raises, 0, :raised, e.class]
end
begin
  value = t.assert_raises(ArgumentError) { 1 }
  p [:assert_raises, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_raises, 1, :raised, e.class]
end
begin
  value = t.assert_respond_to([], :size)
  p [:assert_respond_to, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_respond_to, 0, :raised, e.class]
end
begin
  value = t.assert_respond_to([], :missing_probe)
  p [:assert_respond_to, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_respond_to, 1, :raised, e.class]
end
begin
  value = t.assert_same(token, token)
  p [:assert_same, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_same, 0, :raised, e.class]
end
begin
  value = t.assert_same(token, token.dup)
  p [:assert_same, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_same, 1, :raised, e.class]
end
begin
  value = t.assert_silent() { nil }
  p [:assert_silent, 0, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_silent, 0, :raised, e.class]
end
begin
  value = t.assert_silent() { print 'no' }
  p [:assert_silent, 1, :ok, value.class]
rescue Minitest::Assertion => e
  p [:assert_silent, 1, :raised, e.class]
end
