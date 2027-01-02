# targets: PrettyPrint::Breakable#indent PrettyPrint::Breakable#obj PrettyPrint::Breakable#output PrettyPrint::Breakable#width PrettyPrint::Group#break PrettyPrint::Group#break? PrettyPrint::Group#breakables PrettyPrint::Group#depth PrettyPrint::Group#first? PrettyPrint::GroupQueue#delete PrettyPrint::GroupQueue#deq PrettyPrint::GroupQueue#enq PrettyPrint::SingleLine#breakable PrettyPrint::SingleLine#first? PrettyPrint::SingleLine#flush PrettyPrint::SingleLine#group PrettyPrint::SingleLine#nest PrettyPrint::SingleLine#text PrettyPrint::Text#add PrettyPrint::Text#output PrettyPrint::Text#width
require "prettyprint"
out=+""
s=PrettyPrint::SingleLine.new(out)
s.group(1,"(",")"){ s.nest(1){ s.text("x");s.breakable;s.text("y") } }
s.flush
p [out,s.first?]
text=PrettyPrint::Text.new
text.add("xx",2)
p [text.width,text.output(out,2),out]
q=PrettyPrint.new(out)
b=PrettyPrint::Breakable.new(" ",1,q)
p [b.obj,b.width,b.indent,b.output(out,0)]
g=PrettyPrint::Group.new(3)
p [g.depth,g.break?,g.first?,g.first?,g.breakables.size]
g.break
p g.break?
queue=PrettyPrint::GroupQueue.new
queue.enq(g)
p [queue.delete(g).class,queue.deq]
