# targets: IRB::IrbLoader#irb_load IRB::IrbLoader#load_file IRB::IrbLoader#search_file_from_ruby_path IRB::IrbLoader#source_file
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
loader = IRB::Command::Load.new(c)
p loader.search_file_from_ruby_path(File.expand_path("case.txt")) == File.expand_path("case.txt")
begin
  loader.irb_load(File.expand_path("absent"))
rescue LoadError => e
  p e.class
end
c.verbose = false
loader.source_file("case.txt")
p c.last_value
File.write("other.txt", "8 + 1\n")
loader.load_file("other.txt")
p c.last_value
