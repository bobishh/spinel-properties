# targets: Minitest::SummaryReporter#aggregated_results Minitest::SummaryReporter#old_sync Minitest::SummaryReporter#old_sync= Minitest::SummaryReporter#report Minitest::SummaryReporter#start Minitest::SummaryReporter#statistics Minitest::SummaryReporter#summary Minitest::SummaryReporter#sync Minitest::SummaryReporter#sync= Minitest::SummaryReporter#to_s
require "minitest"
require "stringio"
s = StringIO.new
r = Minitest::SummaryReporter.new(s)
r.start
p [:state, r.old_sync, r.sync]
r.sync = true
r.old_sync = false
r.report
r.total_time = 1.0
p [:summary, r.summary, r.statistics, r.to_s.class, r.aggregated_results(s).equal?(s), s.string.include?("Running:")]
