# targets: IRB::Context#ap_name IRB::Context#ap_name= IRB::Context#verbose IRB::Context#verbose= IRB::Context#rc IRB::Context#rc= IRB::Context#prompt_mode IRB::Context#prompt_mode= IRB::Context#prompt_c IRB::Context#prompt_c= IRB::Context#prompt_i IRB::Context#prompt_i= IRB::Context#prompt_n IRB::Context#prompt_n= IRB::Context#prompt_s IRB::Context#prompt_s= IRB::Context#auto_indent_mode IRB::Context#auto_indent_mode= IRB::Context#back_trace_limit IRB::Context#back_trace_limit= IRB::Context#command_aliases IRB::Context#command_aliases= IRB::Context#echo IRB::Context#echo= IRB::Context#echo_on_assignment IRB::Context#echo_on_assignment= IRB::Context#extra_doc_dirs IRB::Context#extra_doc_dirs= IRB::Context#history_file IRB::Context#history_file= IRB::Context#ignore_eof IRB::Context#ignore_eof= IRB::Context#ignore_sigint IRB::Context#ignore_sigint= IRB::Context#inspect_mode IRB::Context#inspect_mode= IRB::Context#irb_name IRB::Context#irb_name= IRB::Context#irb_path IRB::Context#irb_path= IRB::Context#load_modules IRB::Context#load_modules= IRB::Context#newline_before_multiline_output IRB::Context#newline_before_multiline_output= IRB::Context#return_format IRB::Context#return_format= IRB::Context#save_history IRB::Context#save_history= IRB::Context#with_debugger IRB::Context#with_debugger= IRB::Context#rc? IRB::Context#ignore_eof? IRB::Context#ignore_sigint? IRB::Context#echo? IRB::Context#echo_on_assignment? IRB::Context#newline_before_multiline_output? IRB::Context#verbose? IRB::Context#prompting? IRB::Context#inspect? IRB::Context#use_tracer= IRB::Context#use_loader= IRB::Context#eval_history=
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
c.ap_name = "local"
p [:ap_name, c.ap_name]
c.verbose = false
p [:verbose, c.verbose]
c.rc = false
p [:rc, c.rc]
c.prompt_mode = :SIMPLE
p [:prompt_mode, c.prompt_mode]
c.prompt_c = "c>"
p [:prompt_c, c.prompt_c]
c.prompt_i = "i>"
p [:prompt_i, c.prompt_i]
c.prompt_n = "n>"
p [:prompt_n, c.prompt_n]
c.prompt_s = "s>"
p [:prompt_s, c.prompt_s]
c.auto_indent_mode = false
p [:auto_indent_mode, c.auto_indent_mode]
c.back_trace_limit = 4
p [:back_trace_limit, c.back_trace_limit]
c.command_aliases = {a: :help}
p [:command_aliases, c.command_aliases]
c.echo = false
p [:echo, c.echo]
c.echo_on_assignment = :truncate
p [:echo_on_assignment, c.echo_on_assignment]
c.extra_doc_dirs = ["docs"]
p [:extra_doc_dirs, c.extra_doc_dirs]
c.history_file = "demo.txt"
p [:history_file, c.history_file]
c.ignore_eof = true
p [:ignore_eof, c.ignore_eof]
c.ignore_sigint = false
p [:ignore_sigint, c.ignore_sigint]
c.inspect_mode = false
p [:inspect_mode, c.inspect_mode]
c.irb_name = "demo"
p [:irb_name, c.irb_name]
c.irb_path = "(demo)"
p [:irb_path, c.irb_path]
c.load_modules = []
p [:load_modules, c.load_modules]
c.newline_before_multiline_output = false
p [:newline_before_multiline_output, c.newline_before_multiline_output]
c.return_format = "= %s"
p [:return_format, c.return_format]
c.save_history = 8
p [:save_history, c.save_history]
c.with_debugger = false
p [:with_debugger, c.with_debugger]
p [c.rc?, c.ignore_eof?, c.ignore_sigint?, c.echo?, c.echo_on_assignment?, c.newline_before_multiline_output?, c.verbose?, c.prompting?, c.inspect?]
c.use_tracer = false
c.use_loader = false
c.eval_history = 2
p [IRB.conf[:USE_TRACER], IRB.conf[:USE_LOADER], IRB.conf[:EVAL_HISTORY]]
