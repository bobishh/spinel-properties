# targets: IO.console_size
require "io/console/size"

Display = Struct.new(:winsize)
def IO.console
  Display.new([36, 100])
end

p [:dimensions, IO.console_size]
