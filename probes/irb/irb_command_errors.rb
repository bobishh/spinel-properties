# targets: IRB::Command::Load#execute IRB::Command::Load#execute_internal IRB::Command::LoaderCommand#raise_cmd_argument_error IRB::Command::Require#execute IRB::Command::Require#execute_internal IRB::Command::Source#execute IRB::Command::Source#execute_internal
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
[IRB::Command::Load, IRB::Command::Require, IRB::Command::Source].each do |klass|
  cmd = klass.new(c)
  [-> { cmd.execute("") }, -> { cmd.execute_internal }, -> { cmd.raise_cmd_argument_error }].each do |call|
    begin
      call.call
    rescue IRB::Command::CommandArgumentError => e
      p [klass, e.message]
    end
  end
end
