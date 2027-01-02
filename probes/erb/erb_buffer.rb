# targets: ERB::Compiler#insert_cmd= ERB::Compiler#put_cmd= ERB::Compiler#post_cmd= ERB::Compiler#pre_cmd= ERB::Compiler#add_insert_cmd ERB::Compiler#add_put_cmd ERB::Compiler::Buffer#close ERB::Compiler::Buffer#cr ERB::Compiler::Buffer#push ERB::Compiler::Buffer#script
require "erb"
c = ERB::Compiler.new(nil)
c.pre_cmd = ["before"]
c.post_cmd = ["after"]
c.put_cmd = "text"
c.insert_cmd = "number"
out = ERB::Compiler::Buffer.new(c)
out.push("start")
out.cr
c.add_put_cmd(out, "a\nb")
c.add_insert_cmd(out, "2+3")
out.close
p [:script, out.script, out.close]
