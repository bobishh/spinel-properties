# targets: Bundler::UI::Silent#info Bundler::Thor::Shell#shell= Bundler::UI::Silent#unprinted_warnings Bundler::UI::Shell#debug? Bundler::UI::Shell#level Bundler::UI::Shell#info Bundler::UI::Shell#info? Bundler::UI::Shell#output_stream Bundler::UI::Shell#unprinted_warnings Bundler::UI::Silent#debug Bundler::UI::Silent#silence Bundler::UI::Shell#level= Bundler::UI::Shell#debug Bundler::UI::Silent#confirm Bundler::UI::Silent#ask Bundler::Thor::Shell#with_padding Bundler::UI::Silent#warn Bundler::UI::Silent#debug? Bundler::UI::Silent#error Bundler::UI::Shell#error Bundler::UI::Shell#error? Bundler::Thor::Shell#say_status Bundler::Thor::Shell#say Bundler::Thor::Shell#print_table Bundler::UI::Silent#trace Bundler::UI::Shell#silence Bundler::Thor::LineEditor::Basic#options Bundler::Thor::LineEditor::Basic#prompt Bundler::Thor::LineEditor::Basic#readline Bundler::Thor::LineEditor::Basic.available? Bundler::Thor::LineEditor::Readline::PathCompletion#matches Bundler::Thor::Shell#set_color Bundler::Thor::Shell#terminal_width Bundler::Thor::Shell#print_in_columns Bundler::Thor::Shell::Basic#print_in_columns Bundler::Thor::Shell::ColumnPrinter#print Bundler::Thor::Shell#print_wrapped Bundler::Thor::Shell::Basic#print_wrapped Bundler::Thor::Shell::WrappedPrinter#print Bundler::Thor::Shell#error Bundler::Thor::Shell::Basic#error Bundler::Thor::Shell#say_error Bundler::Thor::Shell::Basic#say_error Bundler::Thor::Shell#yes? Bundler::Thor::Shell::Basic#yes? Bundler::Thor::Shell::Basic#ask Bundler::Thor::LineEditor.readline Bundler::Thor::LineEditor.best_available Bundler::Thor::LineEditor::Readline.available? Bundler::Thor::LineEditor::Readline#readline Bundler::Thor::Shell#no? Bundler::Thor::Shell::Basic#no? Bundler::Thor::Shell#ask Bundler::Thor::Shell#file_collision Bundler::Thor::Shell::Basic#file_collision Bundler::UI::Shell#shell= Bundler::UI::Shell#output_stream= Bundler::UI::Shell#confirm Bundler::UI::Shell#confirm? Bundler::UI::Shell#warn Bundler::UI::Shell#warn? Bundler::UI::Shell#trace Bundler::UI::Shell#add_color Bundler::UI::Shell#progress Bundler::UI::Shell#ask Bundler::UI::Silent#shell= Bundler::UI::Silent#level= Bundler::UI::Silent#output_stream= Bundler::UI::Silent#add_color Bundler::UI::Silent#level Bundler::UI::Silent#output_stream Bundler::UI::Silent#confirm? Bundler::UI::Silent#warn? Bundler::UI::Silent#error? Bundler::UI::Silent#info? Bundler::UI::Silent#progress Bundler::UI::Shell#yes? Bundler::UI::Shell#no? Bundler::UI::Silent#quiet? Bundler::UI::RGProxy#say Bundler::UI::Shell#quiet? Bundler::UI::Silent#yes? Bundler::UI::Silent#no?
require "rubygems"
require "bundler"
require "bundler/ui/shell"
require "bundler/ui/rg_proxy"
require "stringio"
require "readline"
# Only the line input backend is doubled. All Thor and Bundler methods are real.
def Readline.readline(prompt, add_history = false)
  $stdin.gets&.chomp
end
ENV["THOR_COLUMNS"] = "70"
$stdin = StringIO.new("basic\nyes\nno\nline\nno\nyes\nno\nname\n")
thor = Bundler::Thor
shell = thor::Shell::Basic.new
cli = thor.new
cli.shell = shell
editor = thor::LineEditor::Basic.new("read: ",{echo: true})
p [editor.options, editor.prompt,editor.readline,thor::LineEditor::Basic.available?]
File.write("choices.txt","test")
p thor::LineEditor::Readline::PathCompletion.new("cho").matches
p [cli.shell.class.name,cli.set_color("green",:green)]
cli.with_padding { cli.say("padded") }
begin
  cli.terminal_width # outcome=NoMethodError
rescue NoMethodError => err
  raise unless err.name == :terminal_width
  p [err.class.name,err.name]
end
cli.say_status("create","example")
cli.print_table([["one",1],["two",2]])
cli.print_in_columns(%w[one two])
cli.print_wrapped("two words")
cli.error("error message")
cli.say_error("diagnostic")
p [cli.yes?("continue"),cli.no?("stop"),cli.ask("name"),cli.file_collision("file.txt")]
e = RuntimeError.new("sample")
e.set_backtrace(["fixture:1"])
ui = Bundler::UI::Shell.new("no-color"=>true)
silent = Bundler::UI::Silent.new
[ui,silent].each do |out|
  out.shell = shell
  out.level = :debug
  out.output_stream = :stdout
  out.confirm("success")
  out.warn("attention")
  out.warn("attention")
  out.error("invalid")
  out.info("summary")
  out.debug("detail")
  out.trace(e)
  p [out.add_color("hello",:blue),out.level,out.output_stream,out.confirm?,out.warn?,out.error?,out.info?,out.debug?,out.unprinted_warnings]
  p out.silence { out.info? }
  p out.progress { out.output_stream }
  p out.ask("name")
end
p [ui.yes?("continue"),ui.no?("quit"),silent.quiet?]
Bundler::UI::RGProxy.new(ui).say("proxy")
begin
  ui.quiet? # outcome=RuntimeError
rescue RuntimeError => err
  raise unless err.message.include?("valid level")
  p err.message
end
begin
  silent.yes?("ok") # outcome=RuntimeError
rescue RuntimeError => err
  p err.message
end
begin
  silent.no?("ok") # outcome=RuntimeError
rescue RuntimeError => err
  p err.message
end
$stdin = StringIO.new("choice\n")
p thor::LineEditor::Readline.new("option",{}).readline # outcome=test_double
