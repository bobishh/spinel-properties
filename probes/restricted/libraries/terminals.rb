# targets: Reline::ANSI#both_tty? Reline::ANSI#buffered_output Reline::ANSI#clear_screen Reline::ANSI#cursor_pos Reline::ANSI#deprep Reline::ANSI#empty_buffer? Reline::ANSI#encoding Reline::ANSI#erase_after_cursor Reline::ANSI#get_screen_size Reline::ANSI#getc Reline::ANSI#hide_cursor Reline::ANSI#in_pasting? Reline::ANSI#inner_getc Reline::ANSI#input= Reline::ANSI#move_cursor_column Reline::ANSI#move_cursor_down Reline::ANSI#move_cursor_up Reline::ANSI#output= Reline::ANSI#prep Reline::ANSI#read_bracketed_paste Reline::ANSI#read_single_char Reline::ANSI#scroll_down Reline::ANSI#set_bracketed_paste_key_bindings Reline::ANSI#set_default_key_bindings Reline::ANSI#set_default_key_bindings_ansi_cursor Reline::ANSI#set_default_key_bindings_comprehensive_list Reline::ANSI#set_screen_size Reline::ANSI#set_winch_handler Reline::ANSI#show_cursor Reline::ANSI#ungetc Reline::ANSI#with_raw_input Reline::ANSI#write Reline::Windows#buffered_output Reline::Windows#check_input_event Reline::Windows#clear_screen Reline::Windows#cursor_pos Reline::Windows#deprep Reline::Windows#disable_auto_linewrap Reline::Windows#empty_buffer? Reline::Windows#encoding Reline::Windows#erase_after_cursor Reline::Windows#get_console_screen_buffer_info Reline::Windows#get_screen_size Reline::Windows#getc Reline::Windows#hide_cursor Reline::Windows#in_pasting? Reline::Windows#move_cursor_column Reline::Windows#move_cursor_down Reline::Windows#move_cursor_up Reline::Windows#msys_tty? Reline::Windows#output= Reline::Windows#prep Reline::Windows#process_key_event Reline::Windows#scroll_down Reline::Windows#set_default_key_bindings Reline::Windows#set_screen_size Reline::Windows#set_winch_handler Reline::Windows#show_cursor Reline::Windows#ungetc Reline::Windows#win? Reline::Windows#win_legacy_console? Reline::Windows#with_raw_input Reline::Windows#write Reline::Windows::KeyEventRecord#char Reline::Windows::KeyEventRecord#char_code Reline::Windows::KeyEventRecord#control_key_state Reline::Windows::KeyEventRecord#control_keys Reline::Windows::KeyEventRecord#enhanced? Reline::Windows::KeyEventRecord#match? Reline::Windows::KeyEventRecord#virtual_key_code Reline::Windows::Win32API#call
require "rubygems"
require "reline"
require "reline/io/ansi"
require "reline/io/windows"
require "stringio"

class ByteSource < StringIO
  attr_accessor :winsize
  def raw(**) = yield self
  def wait_readable(timeout) = !eof?
end
class KeyBindings
  attr_reader :actions
  def initialize
    @actions = {}
  end
  def add_default_key_binding_by_keymap(map, bytes, action)
    @actions[[map,bytes]] = action
  end
end
class SimulatedConsole < Reline::Windows
  attr_reader :events
  def initialize
    @input_buf, @output_buf = [], []
    @legacy_console = true
    @events = []
    @kbhit = -> { 0 }
    @GetFileType = ->(io) { 1 }
    @GetConsoleScreenBufferInfo = lambda do |handle,bytes|
      bytes.replace([80,30,5,8,7,0,3,79,26].pack("s9"))
      1
    end
    @GetConsoleMode = ->(handle,bytes) { bytes.replace([2].pack("L")); 1 }
    @SetConsoleMode = ->(handle,mode) { @events << [:mode,mode]; 1 }
    @SetConsoleCursorPosition = ->(handle,pos) { @events << [:cursor,pos]; 1 }
    @SetConsoleCursorInfo = ->(handle,bytes) { @events << [:visibility,*bytes.unpack("Li")]; 1 }
    @FillConsoleOutputCharacter = ->(handle,ch,count,at,written) { @events << [:fill,ch,count,at]; 1 }
    @FillConsoleOutputAttribute = ->(handle,attr,count,at,written) { @events << [:attr,attr,count,at]; 1 }
  end
end
class IntegerCall < Reline::Windows::Win32API
  def initialize
    @proto = "I"
    @func = ->(x) { [x + 1] }
  end
end
p [IntegerCall.new.call(5),IntegerCall.new.call(0)] # outcome: double
w = SimulatedConsole.new
a = Reline::ANSI.new
input = ByteSource.new("aébtext\e[201~")
input.winsize = [0,0]
a.input = input # outcome: double
bindings = KeyBindings.new
a.set_default_key_bindings_ansi_cursor(bindings) # outcome: double
a.set_default_key_bindings_comprehensive_list(bindings) # outcome: double
a.set_bracketed_paste_key_bindings(bindings) # outcome: double
p [a.inner_getc(0),a.read_single_char(0),a.getc(0),a.read_bracketed_paste,a.inner_getc(0)] # outcome: double
p [a.both_tty?,a.get_screen_size] # outcome: double
a.set_screen_size(25,90) # outcome: double
[a,w].each do |io|
  output = StringIO.new
  io.output = output # outcome: double
  io.set_default_key_bindings(bindings) # outcome: double
  p [io.encoding.name,io.cursor_pos.to_a,io.get_screen_size,bindings.actions.size] # outcome: double
  old = io.prep # outcome: double
  begin
    io.set_winch_handler { } # outcome: double
    io.ungetc(65) # outcome: double
    p [io.in_pasting?,io.with_raw_input { io.getc(0) },io.empty_buffer?] # outcome: double
    io.buffered_output do # outcome: double
      io.write("sample") # outcome: double
      io.move_cursor_column(4) # outcome: double
      io.move_cursor_down(2) # outcome: double
      io.move_cursor_up(10) # outcome: double
      io.hide_cursor # outcome: double
      io.erase_after_cursor # outcome: double
      io.show_cursor # outcome: double
      io.scroll_down(2) # outcome: double
      io.clear_screen # outcome: double
    end
    p output.string.bytes
  ensure
    io.deprep(old) # outcome: double
  end
end
p [w.win?,w.win_legacy_console?,w.msys_tty?,w.get_console_screen_buffer_info] # outcome: double
w.disable_auto_linewrap { w.write("line") } # outcome: double
p w.events
w.process_key_event(1,65,0,97,0) # outcome: double
w.check_input_event # outcome: double
p w.getc(0)
key = Reline::Windows::KeyEventRecord.new(65,65,Reline::Windows::SHIFT_PRESSED)
p [key.char,key.char_code,key.control_key_state,key.control_keys,key.enhanced?,key.virtual_key_code,key.match?(control_keys: :SHIFT)]
begin
  w.set_screen_size(40,100) # outcome: not_implemented
rescue NotImplementedError => e
  p e.class
end
