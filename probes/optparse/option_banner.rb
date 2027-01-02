# targets: OptionParser#banner OptionParser#banner= OptionParser#program_name OptionParser#program_name= OptionParser#summary_width OptionParser#summary_width= OptionParser#summary_indent OptionParser#summary_indent= OptionParser#set_banner OptionParser#set_program_name OptionParser#set_summary_width OptionParser#set_summary_indent OptionParser#help OptionParser#separator OptionParser#to_a OptionParser#to_s OptionParser#summarize OptionParser#release OptionParser#release= OptionParser#version OptionParser#version= OptionParser#ver OptionParser#inspect OptionParser#pretty_print OptionParser#compsys OptionParser#warn
require "optparse"
require "pp"
require "stringio"
o = OptionParser.new
o.banner = "Usage: sample"
o.program_name = "tool"
o.summary_width = 10
o.summary_indent = " "
p [:before, o.banner, o.program_name, o.summary_width, o.summary_indent]
o.set_banner("Usage: new")
o.set_program_name("demo")
o.set_summary_width(17)
o.set_summary_indent("  ")
o.version = [1, 2]
o.release = "candidate"
o.separator("Flags:")
o.on("-v", "--verbose", "show data")
p [:after, o.banner, o.program_name, o.summary_width, o.summary_indent, o.version, o.release, o.ver]
p [:help, o.help == o.to_s, o.help.include?("Flags:"), o.to_a.length, o.summarize.size, o.inspect.include?("OptionParser")]
out = +""
q = PP.new(out)
o.pretty_print(q)
q.flush
comp = +""
o.compsys(comp, "demo")
p [:formats, !out.empty?, comp.include?("verbose")]
saved = $stderr
sink = StringIO.new
begin
  $stderr = sink
  o.warn("synthetic")
ensure
  $stderr = saved
end
p [:warning, sink.string]
