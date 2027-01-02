# targets: IRB::HelperMethod.all_helper_methods_info IRB::HelperMethod.helper_methods IRB::HelperMethod.register IRB::HelperMethod::Base.description IRB::HelperMethod::Conf#execute IRB::HelpersContainer#conf IRB::HelpersContainer.install_helper_methods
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
h = IRB::HelperMethod
h.register(:conf_demo, h::Conf)
IRB::HelpersContainer.install_helper_methods
p [h.helper_methods.key?(:conf_demo), h.all_helper_methods_info.any? { |row| row[:display_name] == :conf_demo }]
p [h::Base.description, h::Conf.instance.execute.equal?(c), ws.main.conf.equal?(c)]
