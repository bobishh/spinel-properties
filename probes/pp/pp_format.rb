# targets: PP.mcall PP.pp PP.sharing_detection PP.sharing_detection= PP.singleline_pp PP.width_for PP::PPMethods#check_inspect_key PP::PPMethods#comma_breakable PP::PPMethods#guard_inspect_key PP::PPMethods#object_address_group PP::PPMethods#object_group PP::PPMethods#pop_inspect_key PP::PPMethods#pp PP::PPMethods#pp_hash PP::PPMethods#pp_hash_pair PP::PPMethods#pp_object PP::PPMethods#push_inspect_key PP::PPMethods#seplist Kernel.pp Kernel#pretty_inspect Module#pretty_print Module#pretty_print_cycle
require "pp"
require "stringio"
out=+""
q=PP.new(out)
p [PP.width_for(out),PP.mcall([1,2],Array,:size),[1].pretty_inspect]
PP.pp([1,nil],out,10)
PP.singleline_pp({a:2},out)
v=PP.sharing_detection
PP.sharing_detection=true
q.guard_inspect_key do
 x=[]
 q.push_inspect_key(x)
 p q.check_inspect_key(x)
 q.pop_inspect_key(x)
 q.pp(false)
 q.seplist([1,2]){|i|q.pp(i)}
 q.comma_breakable
 q.pp_hash({a:2})
 q.pp_hash_pair(:k,:v)
 q.pp_object(Object.new)
 q.object_group(Object.new){ q.text("text") }
 q.object_address_group(Object.new){ q.text("body") }
 String.pretty_print(q)
 String.pretty_print_cycle(q)
end
q.flush
p out.gsub(/0x[0-9a-f]+/,"ADDR")
PP.sharing_detection=v
Kernel.pp [1,2]
