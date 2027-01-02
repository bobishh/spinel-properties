# targets: OptionParser::Completion#candidate OptionParser::Completion#complete OptionParser::Completion#convert OptionParser::Completion.candidate OptionParser::Completion.completable? OptionParser::Completion.regexp OptionParser::CompletingHash#match
require "optparse"
map = OptionParser::CompletingHash.new
map["red"] = 1
map["rose"] = 2
c = OptionParser::Completion
p [:pattern, c.completable?("red"), c.regexp("re", true).match?("Red")]
p [:candidates, c.candidate("r", &map.method(:each)), map.candidate("r")]
p [:lookup, map.complete("re"), map.convert("red", 1), map.match("red"), map.match("z")]
p [:ambiguous, catch(:ambiguous) { map.complete("r") }]
