# targets: Test::Unit::Assertions#assert_same Test::Unit::Assertions#assert_send Test::Unit::Assertions#assert_throw Test::Unit::Assertions#assert_throws Test::Unit::Assertions#assert_true Test::Unit::Assertions#build_message Test::Unit::Assertions#flunk Test::Unit::Assertions#refute Test::Unit::Assertions#refute_empty Test::Unit::Assertions#refute_equal
require "test/unit/assertions"
t = Object.new.extend(Test::Unit::Assertions)
token = Object.new
begin
  value = t.assert_same(token, token)
  p [:assert_same, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_same, 0, :raised, e.class]
end
begin
  value = t.assert_same(token, token.dup)
  p [:assert_same, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_same, 1, :raised, e.class]
end
begin
  value = t.assert_send([[1], :include?, 1])
  p [:assert_send, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_send, 0, :raised, e.class]
end
begin
  value = t.assert_send([[1], :include?, 2])
  p [:assert_send, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_send, 1, :raised, e.class]
end
begin
  value = t.assert_throw(:done) { throw :done, 4 }
  p [:assert_throw, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_throw, 0, :raised, e.class]
end
begin
  value = t.assert_throw(:done) { 1 }
  p [:assert_throw, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_throw, 1, :raised, e.class]
end
begin
  value = t.assert_throws(:done) { throw :done, 4 }
  p [:assert_throws, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_throws, 0, :raised, e.class]
end
begin
  value = t.assert_throws(:done) { 1 }
  p [:assert_throws, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_throws, 1, :raised, e.class]
end
begin
  value = t.assert_true(true)
  p [:assert_true, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_true, 0, :raised, e.class]
end
begin
  value = t.assert_true(1)
  p [:assert_true, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:assert_true, 1, :raised, e.class]
end
begin
  value = t.build_message('mark', '<?>', 3)
  p [:build_message, 0, :ok, value.to_s]
rescue Test::Unit::AssertionFailedError => e
  p [:build_message, 0, :raised, e.class]
end
begin
  value = t.flunk('forced')
  p [:flunk, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:flunk, 0, :raised, e.class]
end
begin
  value = t.refute(false)
  p [:refute, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute, 0, :raised, e.class]
end
begin
  value = t.refute(true)
  p [:refute, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute, 1, :raised, e.class]
end
begin
  value = t.refute_empty([1])
  p [:refute_empty, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_empty, 0, :raised, e.class]
end
begin
  value = t.refute_empty([])
  p [:refute_empty, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_empty, 1, :raised, e.class]
end
begin
  value = t.refute_equal(1, 2)
  p [:refute_equal, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_equal, 0, :raised, e.class]
end
begin
  value = t.refute_equal(1, 1)
  p [:refute_equal, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_equal, 1, :raised, e.class]
end
