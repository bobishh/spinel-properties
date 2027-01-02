# targets: IO#console_mode IO#console_mode= IO#cooked IO#cooked! IO#cursor IO#echo= IO#echo? IO#getch IO#iflush IO#ioflush IO#noecho IO#oflush IO#raw IO#raw! IO#ttyname IO#winsize IO#winsize= IO::ConsoleMode#echo= IO::ConsoleMode#raw IO::ConsoleMode#raw!
require "io/console"

def probe(operation)
  yield
  p [operation, :accepted]
rescue SystemCallError => e
  p [operation, e.class]
end

reader, writer = IO.pipe
writer.write("sample")
writer.close
p [:pipe, reader.tty?, reader.ttyname]
mode = IO::ConsoleMode.allocate
copy = mode.raw
p [:mode, copy.class, copy.equal?(mode), mode.raw!.equal?(mode)]
mode.echo = false
probe(:read_mode) { reader.console_mode }
probe(:write_mode) { reader.console_mode = mode }
probe(:cooked) { reader.cooked { :inside } }
probe(:cooked!) { reader.cooked! }
probe(:cursor) { reader.cursor }
probe(:echo) { reader.echo? }
probe(:set_echo) { reader.echo = false }
probe(:getch) { reader.getch }
probe(:iflush) { reader.iflush }
probe(:ioflush) { reader.ioflush }
probe(:noecho) { reader.noecho { :inside } }
probe(:oflush) { reader.oflush }
probe(:raw) { reader.raw { :inside } }
probe(:raw!) { reader.raw! }
probe(:size) { reader.winsize }
probe(:resize) { reader.winsize = [24, 80] }
p [:remaining, reader.read]
reader.close
