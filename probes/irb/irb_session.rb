# targets: IRB::Irb#command? IRB::Irb#configure_io IRB::Irb#context IRB::Irb#convert_invalid_byte_sequence IRB::Irb#each_top_level_statement IRB::Irb#encode_with_invalid_byte_sequence IRB::Irb#eval_input IRB::Irb#from_binding IRB::Irb#inspect IRB::Irb#output_value IRB::Irb#parse_input IRB::Irb#read_input IRB::Irb#read_input_nomultiline IRB::Irb#readmultiline IRB::Irb#scanner IRB::Irb#scanner= IRB::Irb#signal_status IRB::Irb#suspend_input_method IRB::Irb#suspend_name IRB::Irb#suspend_workspace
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
c.verbose = false
p [session.context.equal?(c), session.from_binding, session.inspect.include?("@signal_status")]
session.scanner = IRB::RubyLex.new
p [session.scanner.class, session.command?("help"), session.command?("2 + 3"), session.parse_input("\n").class]
p session.signal_status(:IN_INPUT) { :ok }
session.configure_io
session.suspend_name("temp", "sample") { |path, name| p [path, name, c.irb_name] }
session.suspend_workspace(IRB::WorkSpace.new(binding)) { p c.workspace.equal?(ws) }
p c.workspace.equal?(ws)
p session.convert_invalid_byte_sequence("a\xffb".b, Encoding::UTF_8)
p session.encode_with_invalid_byte_sequence(+"hë", Encoding::US_ASCII)
File.write("rows", "a\nb\n3\n")
IRB::FileInputMethod.open("rows") do |stream|
  session.suspend_input_method(stream) do |old|
    p [old.equal?(io), session.read_input(""), session.read_input_nomultiline(""), session.readmultiline]
  end
end
session.each_top_level_statement { |node, line| p [line, node.code] }
c.set_last_value([1, 2])
session.output_value(true)
File.write("expr", "4 + 3\n")
IRB::FileInputMethod.open("expr") { |file| session.suspend_input_method(file) { session.eval_input } }
p c.last_value
