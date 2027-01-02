# targets: Data#pretty_print Data#pretty_print_cycle FalseClass#pretty_print FalseClass#pretty_print_cycle NilClass#pretty_print_cycle Set#pretty_print Set#pretty_print_cycle Struct#pretty_print Struct#pretty_print_cycle TrueClass#pretty_print TrueClass#pretty_print_cycle
require "pp"
Point = Data.define(:a, :b)
Pair = Struct.new(:a, :b)
[true, false, nil, Point.new(1, nil), Pair.new(2, 3), Set[1, 2]].each do |item|
  [5, 50].each do |width|
    text = +""
    q = PP.new(text, width)
    item.pretty_print(q)
    q.flush
    p [:normal, text]
    text = +""
    q = PP.new(text, width)
    item.pretty_print_cycle(q)
    q.flush
    p [:cycle, text]
  end
end
