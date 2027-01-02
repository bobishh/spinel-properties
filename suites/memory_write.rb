require "stringio"
def run_request(f)
  s = decode_string(f[1])
  n = f[2].to_i
  w = f[3].to_i
  io = StringIO.new(s.dup, "r+")
  case f[0]
  when "mem_overwrite"
    io.pos=n
    [io.write("X","ß"),io.size,io.pos,io.string]
  when "mem_truncate"
    [io.truncate(n),io.pos,io.length,io.string]
  when "mem_bytes"
    [io.putc(n), (io << "é").equal?(io),io.string]
  when "mem_print"
    [io.print(n),io.puts([n,nil,"x\n"]),io.printf("%04d",n),io.string]
  when "mem_replace"
    io.read(1)
    io.lineno=n
    io.string=+"Z"
    [io.pos,io.lineno,io.string]
  when "mem_close"
    io.close_read
    a=[io.closed?,io.closed_read?,io.closed_write?]
    io.write(n.to_s)
    io.close_write
    [a,io.closed?,io.string]
  when "mem_clone"
    b=io.dup
    b.read(n)
    [io.pos,b.pos,b.string.equal?(io.string)]
  when "mem_append"
    b=StringIO.new(s.dup,"a+")
    b.pos=n
    [b.syswrite("q"),b.flush.equal?(b),b.pos,b.string]
  end

end
