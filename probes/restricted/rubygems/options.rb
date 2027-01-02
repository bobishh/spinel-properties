# targets: Gem::OptionParser.with Gem::OptionParser#banner= Gem::OptionParser#set_banner Gem::OptionParser#set_program_name Gem::OptionParser#set_summary_indent Gem::OptionParser#set_summary_width Gem::OptionParser#program_name= Gem::OptionParser#summary_indent= Gem::OptionParser#summary_width= Gem::OptionParser#release= Gem::OptionParser#version= Gem::OptionParser#default_argv= Gem::OptionParser#require_exact= Gem::OptionParser#raise_unknown= Gem::OptionParser#banner Gem::OptionParser#program_name Gem::OptionParser#summary_indent Gem::OptionParser#summary_width Gem::OptionParser#release Gem::OptionParser#version Gem::OptionParser#ver Gem::OptionParser#default_argv Gem::OptionParser#require_exact Gem::OptionParser#raise_unknown Gem::OptionParser#inc Gem::OptionParser.inc Gem::OptionParser.accept Gem::OptionParser.top Gem::OptionParser::List#atype Gem::OptionParser.reject Gem::OptionParser#add_officious Gem::OptionParser#accept Gem::OptionParser#reject Gem::OptionParser#define_head Gem::OptionParser#define Gem::OptionParser#define_tail Gem::OptionParser#on_head Gem::OptionParser#on_tail Gem::OptionParser#on Gem::OptionParser#def_head_option Gem::OptionParser#def_option Gem::OptionParser#def_tail_option Gem::OptionParser#separator Gem::OptionParser#top Gem::OptionParser#base Gem::OptionParser#new Gem::OptionParser#remove Gem::OptionParser#parse Gem::OptionParser#parse! Gem::OptionParser#order Gem::OptionParser#order! Gem::OptionParser#permute Gem::OptionParser#permute! Gem::OptionParser#terminate Gem::OptionParser.terminate Gem::OptionParser#help Gem::OptionParser#to_a Gem::OptionParser#to_s Gem::OptionParser#summarize Gem::OptionParser#inspect Gem::OptionParser#candidate Gem::OptionParser#additional_message Gem::OptionParser#compsys Gem::OptionParser#pretty_print Gem::OptionParser#load Gem::OptionParser#environment Gem::OptionParser.getopts Gem::OptionParser#getopts Gem::OptionParser::Arguable.extend_object Gem::OptionParser::Arguable#options= Gem::OptionParser::Arguable#options Gem::OptionParser::Arguable#order! Gem::OptionParser::Arguable#permute! Gem::OptionParser::Arguable#parse! Gem::OptionParser::Arguable#getopts Gem::OptionParser#warn Gem::OptionParser::ParseError#reason Gem::OptionParser::ParseError#args Gem::OptionParser::ParseError#inspect Gem::OptionParser::ParseError#reason= Gem::OptionParser::ParseError#additional= Gem::OptionParser::ParseError#set_option Gem::OptionParser::ParseError#set_backtrace Gem::OptionParser::ParseError#additional Gem::OptionParser::ParseError#message Gem::OptionParser::ParseError#to_s Gem::OptionParser::ParseError#recover Gem::OptionParser::ParseError.filter_backtrace
require "rubygems"
require "rubygems/vendored_optparse"
require "did_you_mean"; require "pp"
op = Gem::OptionParser
parser = op.with { self.banner = "Example" }
parser.set_banner("Fixture")
parser.set_program_name("fixture")
parser.set_summary_indent("  ")
parser.set_summary_width(26)
parser.banner = "Usage: fixture"
parser.program_name = "fixture"
parser.summary_indent = "    "
parser.summary_width = 24
parser.release = "stable"
parser.version = [1,2]
parser.default_argv = ["-n","2"]
parser.require_exact = true
parser.raise_unknown = true
p parser.banner,parser.program_name,parser.summary_indent,parser.summary_width,parser.release,parser.version,parser.ver,parser.default_argv,parser.require_exact,parser.raise_unknown
p parser.inc(nil,2),op.inc(0)
op.accept(:digit,/\d/) { |s| s.to_i }
p op.top.atype.key?(:digit)
op.reject(:digit)
parser.add_officious
parser.accept(:word,/\w+/) { |s| s }
parser.reject(:word)
parser.define_head("-v","--verbose","verbose") { |v| p v }
parser.define("-n N","--number N",Integer,"count") { |n| p n }
parser.define_tail("--stop") { parser.terminate("stopped") }
parser.on_head("--first") { p :first }
parser.on_tail("--last") { p :last }
parser.on("--quiet") { p :quiet }
parser.def_head_option("--head") { p :head }
parser.def_option("--middle") { p :middle }
parser.def_tail_option("--tail") { p :tail }
parser.separator("Usage notes")
p parser.top == parser.base
parser.new
p parser.top == parser.base
parser.remove
p parser.parse,parser.parse!(["-v","a"]),parser.order(["a","--quiet"]),parser.order!(["--first","a"])
p parser.permute(["a","--middle"]),parser.permute!(["a","--last"]),parser.parse(["--stop","two"])
p catch(:terminate) { op.terminate("done") }
p parser.help,parser.to_a.length,parser.to_s == parser.help,parser.summarize.length
p parser.inspect.include?("OptionParser"),parser.candidate("--nu"),parser.additional_message(:long,"numb")
s = +""
parser.compsys(s,"fixture")
p s.include?("--number")
parser.pretty_print(PP.new(s))
p s.length > 0
File.write("options","--number=7\n")
p !!parser.load("options")
ENV["EXAMPLE_FLAGS"] = "--number 8"
p !!parser.environment("EXAMPLE_FLAGS")
p op.getopts(["-a","--long"],"a","long"),op.new.getopts(["-b","abc"],"b:")
argv = ["-v","item"]
op::Arguable.extend_object(argv)
argv.options = parser
p argv.options.equal?(parser)
argv.order!
argv.replace(["item","-v"])
argv.permute!
argv.replace(["--last","one"])
argv.parse!
p argv
argv.replace(["-q"])
p argv.getopts("q")
parser.warn("fixture warning")
begin
  parser.parse(["--missing"])
rescue op::InvalidOption => er
  p er.reason,er.args,er.inspect
  er.reason = "unknown"
  er.additional = {"--missing"=>"!"}
  er.set_option("--missing",true)
  er.set_backtrace(["fixture:1"])
  p er.additional,er.message,er.to_s,er.recover(["arg"]),op::ParseError.filter_backtrace(er.backtrace)
end
