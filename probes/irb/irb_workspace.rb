# targets: IRB::WorkSpace#binding IRB::WorkSpace#evaluate IRB::WorkSpace#filter_backtrace IRB::WorkSpace#load_helper_methods_to_main IRB::WorkSpace#local_variable_get IRB::WorkSpace#local_variable_set IRB::WorkSpace#main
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
p [ws.binding.receiver.equal?(self), ws.main.equal?(self)]
ws.local_variable_set(:demo_var, 7)
p [ws.local_variable_get(:demo_var), ws.evaluate("demo_var ** 2")]
ws.load_helper_methods_to_main
p [ws.filter_backtrace("sample.rb:3"), ws.filter_backtrace("sample.rb:3:in 'irb_binding'")]
