# targets: IO#check_winsize_changed IO#pressed?
require "io/console"

reader, writer = IO.pipe
writer.close
begin
  p [:changed, reader.check_winsize_changed]
rescue NotImplementedError => e
  p [:changed, e.class]
end
begin
  p [:pressed, reader.pressed?(65)]
rescue NotImplementedError => e
  p [:pressed, e.class]
end
reader.close
