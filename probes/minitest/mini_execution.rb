# targets: Minitest::Runnable.inherited Minitest::Runnable.methods_matching Minitest::Runnable.filter_runnable_methods Minitest::Runnable.reset Minitest::Runnable.runnables Minitest::Test.runnable_methods Minitest::Test.i_suck_and_my_tests_are_order_dependent! Minitest::Test.io_lock Minitest::Test.io_lock= Minitest::Test#run Minitest::Test::LifecycleHooks#before_setup Minitest::Test::LifecycleHooks#setup Minitest::Test::LifecycleHooks#after_setup Minitest::Test::LifecycleHooks#before_teardown Minitest::Test::LifecycleHooks#teardown Minitest::Test::LifecycleHooks#after_teardown Minitest::Result.from Minitest::Result#klass Minitest::Result#klass= Minitest::Result#source_location Minitest::Result#source_location= Minitest::Result#class_name Minitest::Result#to_s Minitest::Reportable#class_name Minitest::Reportable#error? Minitest::Reportable#location Minitest::Reportable#passed? Minitest::Reportable#result_code Minitest::Reportable#skipped?
require "minitest"
class LocalSample < Minitest::Test
  def test_value
    assert_equal(2, 1 + 1)
  end
end
LocalSample.i_suck_and_my_tests_are_order_dependent!
p [:discovery, LocalSample.runnable_methods, LocalSample.methods_matching(/test_value/), LocalSample.filter_runnable_methods(include: /none/)]
old = Minitest::Test.io_lock
Minitest::Test.io_lock = old
t = LocalSample.new("test_value")
p [:hooks, t.before_setup, t.setup, t.after_setup, t.before_teardown, t.teardown, t.after_teardown]
r = t.run
begin
  t.class_name
rescue NotImplementedError => e
  p [:abstract, e.class]
end
p [:result, r.class_name, r.passed?, r.result_code, r.skipped?, r.error?, r.assertions, r.location]
copy = Minitest::Result.from(t)
copy.klass = "Other"
copy.source_location = ["fixture.rb", 5]
p [:copy, copy.klass, copy.class_name, copy.source_location, copy.to_s.include?("Other")]
p [:known, Minitest::Runnable.runnables.include?(LocalSample)]
Minitest::Runnable.reset
p [:cleared, Minitest::Runnable.runnables]
