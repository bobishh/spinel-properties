# targets: IRB::Context#workspace IRB::Context#main IRB::Context#workspace_home IRB::Context#home_workspace IRB::Context#replace_workspace IRB::Context#pop_workspace IRB::Context#push_workspace IRB::Context#change_workspace
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
ENV["IRBRC"] = File.expand_path("local.irbrc")
ENV["XDG_CONFIG_HOME"] = Dir.pwd
ENV["IRB_LANG"] = "en_US.UTF-8"
IRB.setup(nil, argv: %w[-f --nocolorize --noautocomplete --nomultiline --nosingleline --noprompt])
IRB.conf[:USE_PAGER] = false
File.write("case.txt", "1 + 2\n")
io = IRB::FileInputMethod.new("case.txt")
ws = IRB::WorkSpace.new(binding)
session = IRB::Irb.new(ws, io)
c = session.context
IRB.conf[:MAIN_CONTEXT] = c
require "irb/ext/change-ws"
require "irb/ext/workspaces"
p [c.workspace.equal?(ws), c.main.equal?(self), c.workspace_home.nil?, c.home_workspace.equal?(ws)]
other = Object.new
c.push_workspace(other)
p c.main.equal?(other)
c.push_workspace
p c.main.equal?(self)
c.pop_workspace
c.replace_workspace(ws)
c.change_workspace
p [c.main.equal?(self), c.pop_workspace]
