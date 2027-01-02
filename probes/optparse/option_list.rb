# targets: OptionParser::List#accept OptionParser::List#add_banner OptionParser::List#append OptionParser::List#atype OptionParser::List#complete OptionParser::List#compsys OptionParser::List#each_option OptionParser::List#get_candidates OptionParser::List#list OptionParser::List#long OptionParser::List#prepend OptionParser::List#pretty_print OptionParser::List#reject OptionParser::List#search OptionParser::List#short OptionParser::List#summarize
require "optparse"
require "pp"
o = OptionParser.new
l = OptionParser::List.new
l.accept(Integer, /\d+/) { |v| v.to_i }
p [:type, l.atype.key?(Integer)]
l.reject(Integer)
p [:removed, l.atype.key?(Integer)]
l.append(*o.make_switch(["-v","--verbose","verbose"]))
l.prepend(*o.make_switch(["-a","--alpha","first"]))
p [:lookups, l.short.keys.sort, l.long.keys.sort, l.list.size, l.search(:long,"verbose").class, l.search(:short,"x"), l.complete(:long, "verb").class]
l.get_candidates(:long) { |names| p [:names, names.sort] }
seen = []
l.each_option { |s| seen << s.class }
lines = []
l.summarize { |line| lines << line }
commands = []
l.compsys({}, {}) { |opt,desc| commands << opt }
out = +""
q = PP.new(out)
l.pretty_print(q)
q.flush
p [:views, seen, lines.size, commands, !out.empty?, l.add_banner([]).class]
