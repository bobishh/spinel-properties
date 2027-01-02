# targets: IO#<< IO#print IO#printf IO#putc IO#puts IO#write IO#flush IO#sync IO#sync= IO#fsync IO#fdatasync
File.open("x", "wb") do |io|
  io.sync = false
  p [:start, io.sync, (io << "a").equal?(io), io.write("b", "", "c")]
  p [:text, io.print(nil, "x"), io.printf("%03d", 7), io.putc("YZ"), io.puts("", "last\n")]
  p [:flush, io.flush.equal?(io), io.fsync, File.binread("x")]
  io.sync = true
  p [:end, io.sync, io.write(""), io.fdatasync]
end
