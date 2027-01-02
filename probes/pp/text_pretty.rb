# targets: String#pretty_print MatchData#pretty_print Symbol#pretty_print_cycle
require "pp"
out = +""
q = PP.new(out, 12)
"one\ntwo".pretty_print(q)
q.flush
p [:string, out]
out = +""
q = PP.new(out, 24)
/(?<x>a)(?<y>b)?/.match("a").pretty_print(q)
q.flush
p [:match, out]
out = +""
q = PP.new(out, 8)
:"x y".pretty_print_cycle(q)
q.flush
p [:symbol, out]
