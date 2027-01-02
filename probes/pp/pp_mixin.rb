# targets: PP::ObjectMixin#pretty_print PP::ObjectMixin#pretty_print_cycle PP::ObjectMixin#pretty_print_inspect PP::ObjectMixin#pretty_print_instance_variables
require "pp"
class Demo
  def initialize = (@n=42)
end
x=Demo.new
p x.pretty_print_instance_variables
buf=+""
q=PP.new(buf)
q.guard_inspect_key do
  x.pretty_print(q)
  x.pretty_print_cycle(q)
end
q.flush
p buf.gsub(/0x[0-9a-f]+/,"ADDR")
begin
  p x.pretty_print_inspect
rescue RuntimeError => e
  p e.class
end
