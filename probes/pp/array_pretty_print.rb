# targets: Array#pretty_print
require "pp"
[[], [1, 2, 3]].each do |item|
  output = +""
  printer = PP.new(output, 6)
  item.pretty_print(printer)
  printer.flush
  p [:pretty_print, output]
end
