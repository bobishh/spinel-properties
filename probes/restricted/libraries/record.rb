# targets: OpenStruct#pretty_print! OpenStruct#pretty_print_cycle! OpenStruct#pretty_print_instance_variables! OpenStruct#pretty_print_inspect! OpenStruct#pretty_inspect! OpenStruct#to_yaml!
require "rubygems"
require "pp"
require "psych"
require "ostruct"
row = OpenStruct.new(name: "red", size: 3)
output = +""
printer = PP.new(output)
row.pretty_print!(printer)
printer.flush
p output
output.clear
row.pretty_print_cycle!(printer)
printer.flush
p [output.include?("OpenStruct"), output.include?("...")]
p row.pretty_print_instance_variables!
p row.pretty_inspect!
p row.to_yaml!
begin
  row.pretty_print_inspect! # outcome RuntimeError
rescue RuntimeError => e
  raise unless e.message == "pretty_print is not overridden for OpenStruct"
  p e.message
end
