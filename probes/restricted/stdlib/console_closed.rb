# targets: IO#getpass IO.console
require "io/console"
# Closing the empty console cache returns before opening a terminal.
p IO.console(:close)
reader, writer = IO.pipe
reader.close
writer.close
begin
  reader.getpass
rescue IOError => e
  p [e.class, reader.closed?]
end
