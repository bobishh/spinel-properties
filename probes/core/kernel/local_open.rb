# targets: Kernel.open Kernel.sleep Kernel.at_exit Kernel.trace_var Kernel.untrace_var
Kernel.at_exit { puts :last }
Kernel.at_exit { puts :first }
File.write("local.txt","abc")
p Kernel.open("local.txt","r"){|f| f.read}
p Kernel.sleep(0).is_a?(Integer)
changes=[]
Kernel.trace_var(:$local_probe) { |v| changes << v }
$local_probe=false
$local_probe=:item
Kernel.untrace_var(:$local_probe)
$local_probe=42
p changes
