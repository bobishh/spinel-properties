# targets: IRB::Command::CD#execute IRB::Command::ChangeWorkspace#execute IRB::Command::CurrentWorkingWorkspace#execute IRB::Command::History#execute IRB::Command::PopWorkspace#execute IRB::Command::PushWorkspace#execute IRB::Command::Workspaces#execute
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
m = IRB::Command
m::CurrentWorkingWorkspace.new(c).execute("")
m::PushWorkspace.new(c).execute("String")
m::Workspaces.new(c).execute("")
m::PopWorkspace.new(c).execute("")
m::ChangeWorkspace.new(c).execute("")
m::CD.new(c).execute("Array")
p c.main == Array
m::CD.new(c).execute("..")
p c.main == self
class FakeInput < IRB::InputMethod
  HISTORY = ["one", "two\nthree\nfour", "five"]
end
c.io = FakeInput.new
m::History.new(c).execute("-g two")
