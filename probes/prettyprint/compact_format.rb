# targets: PrettyPrint#break_outmost_groups PrettyPrint#breakable PrettyPrint#current_group PrettyPrint#fill_breakable PrettyPrint#flush PrettyPrint#genspace PrettyPrint#group PrettyPrint#group_queue PrettyPrint#group_sub PrettyPrint#indent PrettyPrint#maxwidth PrettyPrint#nest PrettyPrint#newline PrettyPrint#output PrettyPrint#text PrettyPrint.format PrettyPrint.singleline_format
require "prettyprint"
[4,30].each do |w|
 buf=+""
 q=PrettyPrint.new(buf,w)
 p [q.output.equal?(buf),q.maxwidth,q.current_group.depth,q.group_queue.class,q.indent,q.newline,q.genspace.call(2)]
 q.group(1,"[","]") do
   q.text("one")
   q.breakable
   q.nest(2){q.group_sub{q.text("two")}}
   q.fill_breakable
   q.text("end")
 end
 q.break_outmost_groups
 q.flush
 p buf
end
p PrettyPrint.format { |q| q.text "A" }
p PrettyPrint.singleline_format { |q| q.text "B" }
