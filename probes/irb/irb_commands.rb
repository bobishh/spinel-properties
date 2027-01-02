# targets: IRB::Command._register_with_aliases IRB::Command.all_commands_info IRB::Command.command_names IRB::Command.command_override_policies IRB::Command.commands IRB::Command.execute_as_command? IRB::Command.extract_ruby_args IRB::Command.load_command IRB::Command.register IRB::Command::Base#execute IRB::Command::Base#irb_context IRB::Command::Base.category IRB::Command::Base.description IRB::Command::Base.execute IRB::Command::Base.help_message IRB::Command::Exit#execute IRB::Command::Measure#execute IRB::Command::Measure#execute_internal IRB::Command::RubyArgsExtractor#ruby_args IRB::Command::RubyArgsExtractor#unwrap_string_literal IRB::ExtendCommandBundle.def_extend_command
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
m.register(:demo, m::Base)
m._register_with_aliases(:demo2, m::Base)
IRB::ExtendCommandBundle.def_extend_command(:demo3, m::Base, nil)
p [m.command_names.include?("demo"), m.command_override_policies.key?(:demo3), m.commands.key?(:demo2)]
p [m.load_command("demo"), m.load_command(:absent), m.all_commands_info.any? { |h| h[:display_name] == :demo }]
p m.execute_as_command?(:demo, public_method: true, private_method: false)
p [m::Base.description, m::Base.category, m::Base.help_message]
b = m::Base.new(c)
p [b.irb_context.equal?(c), b.execute(""), m::Base.execute(c, "")]
p catch(:EXTRACT_RUBY_ARGS) { m.extract_ruby_args(1, 2, ok: true) }
measure = m::Measure.new(c)
p [measure.ruby_args("2, size: 5"), measure.unwrap_string_literal('"a"')]
measure.execute(":time")
measure.execute_internal(:list)
measure.execute(":off")
p catch(:IRB_EXIT) { m::Exit.new(c).execute("") }
