# targets: IO.new IO.open IO.for_fd IO.sysopen IO#reopen Pathname#sysopen File.umask
require "pathname"
File.write("input","abcd")
File.write("next","ef")
p File.umask.is_a?(Integer)
IO.open(IO.sysopen("input")) { |f| p [f.read(1),f.reopen("next").equal?(f),f.read] }
io=IO.new(Pathname.new("input").sysopen)
begin
  shared=IO.for_fd(io.fileno,autoclose:false)
  p [shared.read(1),shared.closed?]
  shared.close
  p [io.closed?,io.rewind,io.read]
ensure
  io.close
end
