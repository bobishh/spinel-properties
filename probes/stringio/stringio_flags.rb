# targets: StringIO#fcntl StringIO#fileno StringIO#fsync StringIO#isatty StringIO#pid StringIO#sync StringIO#sync= StringIO#tty?
require "stringio"
io = StringIO.new(+"x")
p [:descriptor, io.fileno, io.pid, io.tty?, io.isatty]
p [:sync, io.sync, (io.sync = false), io.sync, io.fsync]
begin
  p [:fcntl, io.fcntl(1)]
rescue NotImplementedError => e
  p [:fcntl, e.class]
end
