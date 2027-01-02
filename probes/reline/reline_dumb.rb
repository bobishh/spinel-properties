# targets: Reline::Dumb#buffered_output Reline::Dumb#clear_screen Reline::Dumb#cursor_pos Reline::Dumb#deprep Reline::Dumb#dumb? Reline::Dumb#encoding Reline::Dumb#erase_after_cursor Reline::Dumb#get_screen_size Reline::Dumb#getc Reline::Dumb#hide_cursor Reline::Dumb#in_pasting? Reline::Dumb#input= Reline::Dumb#move_cursor_column Reline::Dumb#move_cursor_down Reline::Dumb#move_cursor_up Reline::Dumb#output= Reline::Dumb#prep Reline::Dumb#scroll_down Reline::Dumb#set_default_key_bindings Reline::Dumb#set_screen_size Reline::Dumb#set_winch_handler Reline::Dumb#show_cursor Reline::Dumb#ungetc Reline::Dumb#with_raw_input Reline::Dumb#write Reline::IO#dumb? Reline::IO#read_single_char Reline::IO#reset_color_sequence Reline::IO#win? Reline::IO.decide_io_gate
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
require "stringio"
io = Reline::IO.decide_io_gate
sink = StringIO.new
io.output = sink
io.input = StringIO.new("")
p [:kind, io.dumb?, Reline::IO.new.dumb?, io.win?, io.encoding.name, io.reset_color_sequence]
io.set_default_key_bindings(Reline::Config.new)
io.set_screen_size(8, 16)
p [:screen, io.get_screen_size, io.cursor_pos, io.in_pasting?]
io.set_winch_handler { raise "unexpected" }
io.ungetc(65)
p [:byte, io.getc(0)]
io.ungetc(66)
p [:char, io.read_single_char(0)]
saved = io.prep
io.with_raw_input { io.buffered_output { io.write("abc") } }
io.hide_cursor
io.move_cursor_column(2)
io.move_cursor_up(1)
io.move_cursor_down(1)
io.erase_after_cursor
io.scroll_down(1)
io.clear_screen
io.show_cursor
io.deprep(saved)
p [:sink, sink.string, io.cursor_pos]
