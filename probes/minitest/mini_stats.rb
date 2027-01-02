# targets: Minitest::StatisticsReporter#assertions Minitest::StatisticsReporter#assertions= Minitest::StatisticsReporter#count Minitest::StatisticsReporter#count= Minitest::StatisticsReporter#errors Minitest::StatisticsReporter#errors= Minitest::StatisticsReporter#failures Minitest::StatisticsReporter#failures= Minitest::StatisticsReporter#passed? Minitest::StatisticsReporter#record Minitest::StatisticsReporter#report Minitest::StatisticsReporter#results Minitest::StatisticsReporter#results= Minitest::StatisticsReporter#skips Minitest::StatisticsReporter#skips= Minitest::StatisticsReporter#start Minitest::StatisticsReporter#start_time Minitest::StatisticsReporter#start_time= Minitest::StatisticsReporter#total_time Minitest::StatisticsReporter#total_time= Minitest::StatisticsReporter#warnings Minitest::StatisticsReporter#warnings=
require "minitest"
require "stringio"
s = Minitest::StatisticsReporter.new(StringIO.new)
s.start
p [:before, s.start_time.is_a?(Numeric), s.passed?, s.results, s.count, s.assertions]
s.start_time = Minitest.clock_time
s.results = []
s.count = 0
s.assertions = 0
s.failures = s.skips = s.errors = s.warnings = 0
[nil, Minitest::Skip.new("skip"), Minitest::Assertion.new("bad")].each do |failure|
  r = Minitest::Result.new("sample")
  r.assertions = 2
  r.failures = [failure].compact
  s.record(r)
end
s.report
s.total_time = 1.5
p [:totals, s.passed?, s.total_time, s.count, s.assertions, s.failures, s.skips, s.errors, s.warnings, s.results.size]
