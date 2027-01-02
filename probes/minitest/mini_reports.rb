# targets: Minitest::Reporter#io Minitest::Reporter#io= Minitest::Reporter#options Minitest::Reporter#options= Minitest::AbstractReporter#passed? Minitest::AbstractReporter#prerecord Minitest::AbstractReporter#record Minitest::AbstractReporter#report Minitest::AbstractReporter#start Minitest::AbstractReporter#synchronize Minitest::CompositeReporter#<< Minitest::CompositeReporter#io Minitest::CompositeReporter#passed? Minitest::CompositeReporter#prerecord Minitest::CompositeReporter#record Minitest::CompositeReporter#report Minitest::CompositeReporter#reporters Minitest::CompositeReporter#reporters= Minitest::CompositeReporter#start Minitest::ProgressReporter#prerecord Minitest::ProgressReporter#record
require "minitest"
require "stringio"
sink = StringIO.new
a = Minitest::Reporter.new
a.io = sink
a.options = {verbose: true}
r = Minitest::Result.new("sample")
r.time = 0.25
p [:base, a.io.equal?(sink), a.options, a.start, a.prerecord(String,"sample"), a.record(r), a.report, a.passed?, a.synchronize { :locked }]
b = Minitest::ProgressReporter.new(sink, a.options)
c = Minitest::CompositeReporter.new
c.reporters = [a]
c << b
c.start
c.prerecord(String,"sample")
c.record(r)
c.report
p [:combined, c.reporters.size, c.passed?, c.io.equal?(sink), sink.string]
