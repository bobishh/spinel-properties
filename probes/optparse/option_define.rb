# targets: OptionParser#def_option OptionParser#def_head_option OptionParser#def_tail_option OptionParser#define OptionParser#define_head OptionParser#define_tail OptionParser#add_officious OptionParser#make_switch OptionParser#new OptionParser#remove OptionParser#base OptionParser#top OptionParser.top OptionParser.with OptionParser#accept OptionParser#reject OptionParser.accept OptionParser.reject OptionParser#inc OptionParser.inc OptionParser#terminate OptionParser.terminate
require "optparse"
o = OptionParser.with { self.banner = "sample" }
o.add_officious
p [:layers, OptionParser.top.class, o.base.class, o.top.equal?(o.base)]
o.new
o.define("-v")
o.define_head("-a")
o.define_tail("-z")
o.def_option("-e")
o.def_head_option("-f")
o.def_tail_option("-g")
p [:switches, o.help.lines.map(&:strip), o.make_switch(["--count=N", Integer]).first.class]
o.remove
p [:after, o.help.include?("-v")]
class FixtureType; end
o.accept(FixtureType, /.+/) { |s| s.upcase }
o.on("--name=X", FixtureType) { |s| p [:value, s] }
o.parse!(["--name=abc"])
o.reject(FixtureType)
OptionParser.accept(FixtureType, /.+/) { |s| s }
OptionParser.reject(FixtureType)
p [:inc, o.inc(nil, 2), OptionParser.inc(0), OptionParser.inc(3)]
p [:stop, catch(:terminate) { o.terminate("done") }, catch(:terminate) { OptionParser.terminate(false) }]
