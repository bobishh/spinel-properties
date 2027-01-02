# targets: Test::Unit::Assertions#refute_same
require "test/unit/assertions"
t = Object.new.extend(Test::Unit::Assertions)
token = Object.new
begin
  value = t.refute_same(token, token.dup)
  p [:refute_same, 0, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_same, 0, :raised, e.class]
end
begin
  value = t.refute_same(token, token)
  p [:refute_same, 1, :ok, value.class]
rescue Test::Unit::AssertionFailedError => e
  p [:refute_same, 1, :raised, e.class]
end
