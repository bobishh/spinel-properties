# targets: IRB::Context#__inspect__ IRB::Context#__to_s__ IRB::Context#inspect IRB::Context#to_s IRB::Context#inspect_method IRB::Context#inspect_last_value IRB::Context#inspector_support_stream_output? IRB::Context#file_input? IRB::Context#from_binding? IRB::Context#io IRB::Context#io= IRB::Context#irb IRB::Context#irb= IRB::Context#thread IRB::Context#local_variables IRB::Context#parse_input IRB::Context#evaluate IRB::Context#evaluate_expression IRB::Context#colorize_input IRB::Context#set_last_value IRB::Context#last_value IRB::Context#safe_method_call_on_main IRB::Context#use_autocomplete IRB::Context#use_autocomplete? IRB::Context#use_multiline IRB::Context#use_multiline? IRB::Context#use_readline IRB::Context#use_readline? IRB::Context#use_reline IRB::Context#use_reline? IRB::Context#use_singleline IRB::Context#use_singleline?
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
c.irb = session
c.io = io
p [c.irb.equal?(session), c.io.equal?(io), c.file_input?, c.from_binding?, c.thread == Thread.current]
p [c.use_autocomplete, c.use_autocomplete?, c.use_multiline, c.use_multiline?, c.use_reline, c.use_reline?, c.use_singleline, c.use_singleline?, c.use_readline, c.use_readline?]
p [c.__inspect__.include?("IRB::Context"), c.__to_s__.include?("IRB::Context"), c.inspect.include?("conf.echo="), c.to_s.include?("conf.echo=")]
p [c.local_variables.include?(:ws), c.safe_method_call_on_main(:class)]
p c.colorize_input("x = 1", complete: true)
node = c.parse_input("x = 1", true)
c.evaluate(node, 1)
p [node.class, c.last_value, c.evaluate_expression("x + 2", 2)]
c.set_last_value([1, nil])
p [c.inspect_method.class, c.inspector_support_stream_output?, c.inspect_last_value, c.last_value]
