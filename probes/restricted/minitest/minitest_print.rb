# targets: Minitest::VendoredPathExpander#args Minitest.plugin_pride_options Minitest.plugin_sprint_options OptionParser#deprecate OptionParser#hidden OptionParser#alias OptionParser#topdict Minitest::PrideIO.pride! Minitest.plugin_pride_init Minitest::PrideIO.pride? Minitest.plugin_sprint_init Minitest::Sprint::SprintReporter#results= Minitest::Sprint::SprintReporter#style= Minitest::Sprint::RakeReporter#name= Minitest::PrideIO#io Minitest::Sprint::RakeReporter#name Minitest::PrideIO#print Minitest::PrideIO#pride Minitest::PrideIO#puts Minitest::PrideIO#method_missing Minitest::PrideLOL#pride Minitest::Sprint::SprintReporter#record Minitest::Sprint::SprintReporter#results Minitest::Sprint::RakeReporter#print_list Minitest::Sprint::SprintReporter#style Minitest::Sprint::SprintReporter#report Minitest::Sprint::SprintReporter#print_list Minitest::Sprint.run
require "rubygems"
require "minitest"
require "optparse"
require "minitest/pride_plugin"
require "minitest/sprint_plugin"
require "stringio"
# Disable test autorun while exercising reporters against synthetic results.
def Minitest.autorun
  false
end
io = StringIO.new
def io.tty?
  true
end
ENV["TERM"] = "dumb"
opts = OptionParser.new
options = {io: io}
Minitest.reporter = Minitest::CompositeReporter.new
Minitest.reporter << Minitest::Reporter.new(io)
Minitest.plugin_pride_options(opts,options)
Minitest.plugin_sprint_options(opts,options)
opts.hidden("--details") { options[:details] = true }
opts.deprecate("--legacy","--details")
opts.alias("details","notes")
p [opts.topdict("details").key?("notes"),opts.to_s.include?("legacy")]
opts.parse!(%w[--notes --pride --rake unit])
Minitest.plugin_pride_init(options)
Minitest.plugin_sprint_init(options)
color,task = Minitest.reporter.reporters
output = color.io
p [output.class.name,output.io == io,Minitest::PrideIO.pride?,options[:details],options[:sprint],task.name]
output.print(".")
output.print("F")
output.puts("Finished")
p [output.string.include?("*"),output.string.include?("F"),output.pride("S")]
p Minitest::PrideLOL.new(io).pride("text")
bad = Minitest::Result.new("test_total")
bad.klass = "Sample"
bad.source_location = ["test/total_test.rb",4]
bad.failures << Minitest::Assertion.new("expected 4")
good = Minitest::Result.new("test_pass")
skip = Minitest::Result.new("test_missing")
skip.failures << Minitest::Skip.new("optional")
task.name = "unit"
task.record(bad)
task.print_list
reporter = Minitest::Sprint::SprintReporter.new(:lines)
[good,bad,skip].each { |result| reporter.record(result) }
p [reporter.style,reporter.results.map(&:name)]
reporter.report
reporter.style = :regexp
reporter.print_list
Dir.mkdir("test")
File.write("test/total_test.rb", "module SprintFixture; TOTAL = 4; end")
p Minitest::Sprint.run(["test/total_test.rb","--seed","2"]).args
p SprintFixture::TOTAL
