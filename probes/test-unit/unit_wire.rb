# targets: Test::Unit::ProcessTestResult#add_assertion Test::Unit::ProcessTestResult#add_error Test::Unit::ProcessTestResult#add_failure Test::Unit::ProcessTestResult#add_notification Test::Unit::ProcessTestResult#add_omission Test::Unit::ProcessTestResult#add_pass Test::Unit::ProcessTestResult#add_pending Test::Unit::ProcessTestResult#add_run
require "test/unit/process-test-result"
require "stringio"
sink = StringIO.new(+"".b)
r = Test::Unit::ProcessTestResult.new(sink)
r.add_run
r.add_pass
r.add_assertion
r.add_error("bad")
r.add_failure("unexpected")
r.add_pending("later")
r.add_omission("skip")
r.add_notification("info")
p [:records, sink.string.scan("action").size, sink.string.include?("add_pass"), sink.string.include?("add_error"), sink.string.include?("add_notification")]
