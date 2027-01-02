# targets: IO#beep IO#clear_screen IO#cursor= IO#cursor_down IO#cursor_left IO#cursor_right IO#cursor_up IO#erase_line IO#erase_screen IO#goto IO#goto_column IO#scroll_backward IO#scroll_forward
require "io/console"

reader, writer = IO.pipe
p [:move, writer.goto(0, 4).equal?(writer), writer.goto_column(7).equal?(writer)]
writer.cursor = [2, 3]
writer.cursor_down(1)
writer.cursor_left(3)
writer.cursor_up(0)
writer.cursor_up(2)
writer.cursor_right(-1)
writer.scroll_forward(2)
writer.scroll_backward(4)
writer.erase_line(1)
writer.erase_screen(3)
writer.clear_screen
p [:bell, writer.beep.equal?(writer)]
begin
  writer.erase_line(3)
rescue ArgumentError => e
  p [:bad_mode, e.class]
end
writer.close
p [:output, reader.read.bytes]
reader.close
