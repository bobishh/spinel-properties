# targets: Minitest.empty_run! Minitest.run_all_suites Minitest::Runnable.on_signal Minitest::Runnable.with_info_handler Minitest::Runnable.run Minitest::Runnable.run_suite Minitest::Test.make_my_diffs_pretty!
require "minitest"
require "stringio"
Minitest.info_signal = nil
Minitest.seed = 3
Minitest::Runnable.reset
class LocalSuite < Minitest::Test
  make_my_diffs_pretty!
  def test_success
    assert true
  end
end
r = Minitest::StatisticsReporter.new(StringIO.new)
p [:empty, Minitest.empty_run!({}), LocalSuite.on_signal(nil, nil) { :ok }, LocalSuite.with_info_handler { :ok }]
LocalSuite.run(LocalSuite, "test_success", r)
p [:one, r.count, r.assertions, LocalSuite.new("sample").mu_pp([1])]
LocalSuite.run_suite(r, include: /missing/)
p [:none, r.count]
Minitest.run_all_suites(r, {})
p [:all, r.count, r.assertions, r.passed?]
