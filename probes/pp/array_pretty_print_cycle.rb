# targets: Array#pretty_print_cycle
require "pp"
[[], [1, 2, 3]].each do |item|
  output = +""
  printer = PP.new(output, 6)
  item.pretty_print_cycle(printer)
  printer.flush
  p [:pretty_print_cycle, output]
end
