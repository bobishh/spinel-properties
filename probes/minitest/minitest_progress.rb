# targets: Minitest::ProgressReporter#prerecord Minitest::ProgressReporter#record
require "minitest"
require "stringio"
[true,false].each do |verbose|
  io = StringIO.new
  reporter = Minitest::ProgressReporter.new(io,verbose: verbose)
  result = Minitest::Result.new("test_shapes")
  result.time = 0.25
  reporter.prerecord(Array,result.name)
  p [:before,verbose,io.string]
  reporter.record(result)
  p [:success,verbose,io.string]
  result.failures << Minitest::Assertion.new("mismatch")
  reporter.record(result)
  p [:failure,verbose,io.string]
end
