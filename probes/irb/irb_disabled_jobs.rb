# targets: IRB::Command::Foreground#execute IRB::Command::Foreground#execute_internal IRB::Command::IrbCommand#execute IRB::Command::IrbCommand#execute_internal IRB::Command::Jobs#execute IRB::Command::Kill#execute IRB::Command::Kill#execute_internal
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
require "stringio"
c.with_debugger = true
warnings = StringIO.new
original = $stderr
begin
  $stderr = warnings
  m = IRB::Command
  [m::IrbCommand, m::Kill, m::Jobs, m::Foreground].each do |klass|
    cmd = klass.new(c)
    p [klass, cmd.execute("")]
    p cmd.execute_internal unless klass == m::Jobs
  end
ensure
  $stderr = original
end
p warnings.string.lines.grep(/not available/).size
