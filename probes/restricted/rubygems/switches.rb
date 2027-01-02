# targets: Gem::OptionParser::CompletingHash#match Gem::OptionParser::Completion#convert Gem::OptionParser::Completion#complete Gem::OptionParser::Completion#candidate Gem::OptionParser::Completion.regexp Gem::OptionParser::Completion.completable? Gem::OptionParser::Completion.candidate Gem::OptionParser::List#accept Gem::OptionParser::List#reject Gem::OptionParser#make_switch Gem::OptionParser::List#append Gem::OptionParser::List#prepend Gem::OptionParser::List#long Gem::OptionParser::List#short Gem::OptionParser::List#list Gem::OptionParser::List#search Gem::OptionParser::Switch#switch_name Gem::OptionParser::List#complete Gem::OptionParser::List#get_candidates Gem::OptionParser::List#summarize Gem::OptionParser::List#compsys Gem::OptionParser::List#add_banner Gem::OptionParser::List#pretty_print Gem::OptionParser::List#each_option Gem::OptionParser::Switch#short Gem::OptionParser::Switch#long Gem::OptionParser::Switch#desc Gem::OptionParser::Switch#arg Gem::OptionParser::Switch#pattern Gem::OptionParser::Switch#conv Gem::OptionParser::Switch#block Gem::OptionParser::Switch::RequiredArgument#pretty_head Gem::OptionParser::Switch::RequiredArgument#parse Gem::OptionParser::Switch#omitted_argument Gem::OptionParser::Switch#add_banner Gem::OptionParser::Switch#match_nonswitch? Gem::OptionParser::Switch#summarize Gem::OptionParser::Switch#compsys Gem::OptionParser::Switch#pretty_print Gem::OptionParser::Switch#pretty_print_contents Gem::OptionParser::Switch::NoArgument#pretty_head Gem::OptionParser::Switch::NoArgument#parse Gem::OptionParser::Switch::OptionalArgument#pretty_head Gem::OptionParser::Switch::OptionalArgument#parse Gem::OptionParser::Switch::PlacedArgument#pretty_head Gem::OptionParser::Switch::PlacedArgument#parse Gem::OptionParser::Switch.guess Gem::OptionParser::Switch.pattern Gem::OptionParser::Switch::NoArgument.pattern Gem::OptionParser::Switch::NoArgument.incompatible_argument_styles Gem::OptionParser::Switch.incompatible_argument_styles
require "rubygems"
require "rubygems/vendored_optparse"
require "pp"
op = Gem::OptionParser
table = op::CompletingHash.new
table["red"] = 1
table["blue"] = 2
p table.match("bl"),table.convert("red",1),table.complete("r"),table.candidate("b")
p op::Completion.regexp("r",false).match?("red"),op::Completion.completable?("blue")
p op::Completion.candidate("r") { |&emit| table.each(&emit) }
list = op::List.new
list.accept(:sample,/sample/)
p list.atype.key?(:sample)
list.reject(:sample)
parser = op.new
list.append(*parser.make_switch(["-v","--verbose","extra detail"],proc { |v| v }))
list.prepend(*parser.make_switch(["--number N",Integer,"count"]))
list.append(*parser.make_switch(["--opt[=VAL]"]))
list.append(*parser.make_switch(["--place [VALUE]"]))
p list.long.keys,list.short.keys,list.list.size,list.search(:long,"verbose").switch_name,list.complete(:long,"ve").first
list.get_candidates(:long) { |keys| p keys }
list.summarize({}, {},24) { |s| p s }
list.compsys({}, {}) { |opt,text| p opt,text }
p list.add_banner(+"Usage")
q = PP.new(+"")
list.pretty_print(q)
list.each_option do |sw|
  p sw.short,sw.long,sw.desc,sw.arg,sw.pattern.class.name,sw.conv.class.name,sw.block.class.name,sw.pretty_head
  p sw.parse(nil,["2"]).last unless sw.block
  p sw.parse(nil,[]).last if sw.block
  p sw.omitted_argument(["x",1,nil]),sw.add_banner(+""),sw.match_nonswitch?("text")
  sw.summarize({}, {},24) { |s| p s }
  sw.compsys({}, {}) { |opt,desc| p opt,desc }
  sw.pretty_print(q)
  sw.pretty_print_contents(q)
end
sw = op::Switch
p sw.guess("[VAL]").name,sw.pattern.name,sw::NoArgument.pattern.name
p sw::NoArgument.incompatible_argument_styles("x",sw::OptionalArgument)
begin
  sw.incompatible_argument_styles("x",sw::RequiredArgument) # outcome ArgumentError
rescue ArgumentError => ex
  p ex.message
end
