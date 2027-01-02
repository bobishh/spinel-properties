# targets: Test::Unit::Fixture.included Test::Unit::Fixture::ClassMethods#cleanup Test::Unit::Fixture::ClassMethods#fixture Test::Unit::Fixture::ClassMethods#setup Test::Unit::Fixture::ClassMethods#teardown Test::Unit::Fixture::ClassMethods#unregister_cleanup Test::Unit::Fixture::ClassMethods#unregister_setup Test::Unit::Fixture::ClassMethods#unregister_teardown Test::Unit::Fixture::Fixture#[] Test::Unit::Fixture::Fixture#after_callbacks Test::Unit::Fixture::Fixture#before_callbacks Test::Unit::Fixture::Fixture#cleanup Test::Unit::Fixture::Fixture#setup Test::Unit::Fixture::Fixture#teardown Test::Unit::Fixture::HookPoint#after_append_callbacks Test::Unit::Fixture::HookPoint#after_prepend_callbacks Test::Unit::Fixture::HookPoint#before_append_callbacks Test::Unit::Fixture::HookPoint#before_prepend_callbacks Test::Unit::Fixture::HookPoint#register Test::Unit::Fixture::HookPoint#unregister
require "test/unit/testcase"
class HookSample < Test::Unit::TestCase; end
c = HookSample
Test::Unit::Fixture.included(c)
c.setup(:alpha)
c.cleanup(:beta)
c.teardown(:gamma)
f = c.fixture
p [:sets, f[:setup].equal?(f.setup), f.cleanup.class, f.teardown.class]
h = f.setup
h.register(:first, before: :prepend)
h.register(:last, after: :append)
p [:groups, h.after_append_callbacks.include?(:last), h.after_prepend_callbacks.size, h.before_append_callbacks.size, h.before_prepend_callbacks.include?(:first)]
p [:order, f.before_callbacks(:setup).map(&:to_s), f.after_callbacks(:setup).map(&:to_s)]
h.unregister(:first)
c.unregister_setup(:alpha)
c.unregister_cleanup(:beta)
c.unregister_teardown(:gamma)
begin
  h.register(:bad, before: :unknown)
rescue ArgumentError => e
  p [:invalid, e.class]
end
