# targets: Hash#pretty_print_cycle
require "pp"
[{}, {a: 1, b: 2}].each do |item|
  output = +""
  printer = PP.new(output, 6)
  item.pretty_print_cycle(printer)
  printer.flush
  p [:pretty_print_cycle, output]
end
