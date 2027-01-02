# targets: Tempfile#goto Tempfile#goto_column Tempfile#cursor= Tempfile#cursor_left Tempfile#cursor_right Tempfile#cursor_up Tempfile#cursor_down Tempfile#scroll_backward Tempfile#scroll_forward Tempfile#erase_line Tempfile#erase_screen Tempfile#clear_screen Tempfile#beep
require "io/console"
require "tempfile"
file = Tempfile.new("screen", ".")
begin
  raise if file.tty?
  file.goto(1, 2)
  file.goto_column(3)
  file.cursor = [1, 1]
  file.cursor_left(1)
  file.cursor_right(2)
  file.cursor_up(2)
  file.cursor_down(3)
  file.scroll_backward(1)
  file.scroll_forward(3)
  file.erase_line(1)
  file.erase_screen(2)
  file.clear_screen
  file.beep
  file.rewind
  p file.read.bytes
  begin
    file.erase_line(3)
  rescue ArgumentError => error
    p error.class
  end
ensure
  file.close!
end
