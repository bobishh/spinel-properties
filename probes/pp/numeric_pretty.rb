# targets: Range#pretty_print Numeric#pretty_print Numeric#pretty_print_cycle
require "pp"
out = +""
q = PP.new(out, 4)
(1...10).pretty_print(q)
q.flush
p [:range, out]
out = +""
q = PP.new(out, 4)
(-3).pretty_print(q)
q.flush
p [:number, out]
out = +""
q = PP.new(out, 4)
(-3).pretty_print_cycle(q)
q.flush
p [:cycle, out]
