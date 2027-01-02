# targets: IRB::ReadlineInputMethod#completion_info IRB::ReadlineInputMethod#eof? IRB::ReadlineInputMethod#inspect IRB::ReadlineInputMethod.initialize_readline IRB::RelineInputMethod#auto_indent IRB::RelineInputMethod#check_termination IRB::RelineInputMethod#completion_info IRB::RelineInputMethod#display_document IRB::RelineInputMethod#dynamic_prompt IRB::RelineInputMethod#eof? IRB::RelineInputMethod#inspect IRB::RelineInputMethod#rdoc_ri_driver IRB::RelineInputMethod#retrieve_doc_namespace IRB::RelineInputMethod#show_doc_dialog_proc IRB::StdioInputMethod#encoding IRB::StdioInputMethod#eof? IRB::StdioInputMethod#inspect IRB::StdioInputMethod#line IRB::StdioInputMethod#readable_after_eof? IRB::StdioInputMethod#gets IRB::ReadlineInputMethod#prompting? IRB::RelineInputMethod#prompting?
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
require "io/wait"
class LocalStdio < IRB::StdioInputMethod
  def initialize(file)
    @stdin = file
    @line = []
    @line_no = 0
  end
end
File.open("case.txt", "r:UTF-8") do |f|
  input = LocalStdio.new(f)
  p [input.inspect, input.encoding.name, input.readable_after_eof?, input.eof?, input.gets, input.line(1), input.eof?]
end
class LocalReline < IRB::RelineInputMethod
  def initialize(bind)
    @completor = IRB::RegexpCompletor.new
    @eof = true
    @completion_params = ["", "", "", bind]
    @rdoc_ri_driver = nil
  end
end
class LocalReadline < IRB::ReadlineInputMethod
  def initialize
    @eof = false
  end
end
IRB::ReadlineInputMethod.initialize_readline
line = LocalReline.new(binding)
[LocalReadline.new, line].each do |item|
  p [item.completion_info, item.eof?, item.inspect.include?("InputMethod"), item.prompting?]
end
p [line.check_termination { :done }.call, line.auto_indent { 1 }.call, line.dynamic_prompt { ">" }.call]
p [line.show_doc_dialog_proc.lambda?, line.retrieve_doc_namespace("[].length"), line.rdoc_ri_driver, line.display_document("missing")]
