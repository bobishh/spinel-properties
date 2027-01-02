# targets: ERB#make_compiler ERB#set_eoutvar ERB::Compiler#compile ERB::Compiler#make_scanner ERB::Compiler#percent ERB::Compiler#prepare_trim_mode ERB::Compiler#trim_mode ERB::Compiler#insert_cmd ERB::Compiler#put_cmd ERB::Compiler#post_cmd ERB::Compiler#pre_cmd
require "erb"
e = ERB.new("")
c = e.make_compiler("%<>")
p [:modes, c.percent, c.trim_mode, c.prepare_trim_mode(0), c.prepare_trim_mode(1), c.prepare_trim_mode("-")]
p [:scanner, c.make_scanner("").class]
e.set_eoutvar(c, "_sample")
p [:config, c.insert_cmd, c.put_cmd, c.pre_cmd, c.post_cmd]
p [:result, c.compile("a<%= 2 %>\n").first]
begin
  c.compile("a".encode("UTF-16"))
rescue ArgumentError => err
  p [:encoding, err.class]
end
