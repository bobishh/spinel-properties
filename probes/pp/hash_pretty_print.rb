# targets: Hash#pretty_print
require "pp"
[{}, {a: 1, b: 2}].each do |item|
  output = +""
  printer = PP.new(output, 6)
  item.pretty_print(printer)
  printer.flush
  p [:pretty_print, output]
end
