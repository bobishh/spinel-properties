# targets: OptionParser::Switch#add_banner OptionParser::Switch#arg OptionParser::Switch#block OptionParser::Switch#compsys OptionParser::Switch#conv OptionParser::Switch#desc OptionParser::Switch#long OptionParser::Switch#match_nonswitch? OptionParser::Switch#omitted_argument OptionParser::Switch#pattern OptionParser::Switch#pretty_print OptionParser::Switch#pretty_print_contents OptionParser::Switch#short OptionParser::Switch#summarize OptionParser::Switch#switch_name OptionParser::Switch.guess OptionParser::Switch.incompatible_argument_styles OptionParser::Switch.pattern OptionParser::Switch::NoArgument.incompatible_argument_styles OptionParser::Switch::NoArgument.pattern
require "optparse"
require "pp"
o = OptionParser.new
s = o.make_switch(["-v", "--verbose", "detail"]).first
p [:metadata, s.arg, s.block, s.conv.class, s.desc, s.long, s.short, s.pattern.class, s.switch_name]
p [:matching, s.match_nonswitch?("x"), s.omitted_argument([nil,nil]), s.add_banner([]).class]
s.compsys({}, {}) { |opt,desc| p [:completion, opt, desc] }
s.summarize { |line| p [:summary, line] }
out = +""
q = PP.new(out)
s.pretty_print(q)
s.pretty_print_contents(q)
q.flush
p [:printed, !out.empty?]
k = OptionParser::Switch
p [:forms, k.guess("=N"), k.guess("[=X]"), k.pattern, k::NoArgument.pattern, k::NoArgument.incompatible_argument_styles(nil,nil)]
begin
  k.incompatible_argument_styles("x", k::NoArgument)
rescue ArgumentError => e
  p [:invalid, e.class]
end
