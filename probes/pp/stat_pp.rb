# targets: File::Stat#pretty_print
require "pp"
File.write("data", "abc")
[16, 100].each do |width|
  out = +""
  printer = PP.new(out, width)
  File.stat("data").pretty_print(printer)
  printer.flush
  p [width, out.include?("size=3"), out.include?("File::Stat"), out.include?("\n")]
end
