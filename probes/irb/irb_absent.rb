# targets: IRB::IrbLoader#old IRB::Locale#load IRB::Irb#debug_break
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
p session.debug_break
begin
  IRB::Command::Load.new(c).old
rescue NameError => e
  p [e.class, e.name]
end
begin
  IRB::Locale.new("en_US.UTF-8").load(File.expand_path("missing"))
rescue LoadError, ArgumentError => e
  p e.class
end
