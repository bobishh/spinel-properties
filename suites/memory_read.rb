require "stringio"
def run_request(f)
  s = decode_string(f[1])
  n = f[2].to_i
  w = f[3].to_i
  io = StringIO.new(s.dup, "r+")
  case f[0]
  when "mem_take"
    [io.read(n),io.pos,io.eof?]
  when "mem_buffer"
    buf=+"prev"
    v=io.readpartial(n,buf)
    [v.equal?(buf),buf,io.pos]
  when "mem_seek"
    [io.seek(n,w),io.tell,io.getbyte]
  when "mem_char"
    [io.getc,io.getbyte,io.readchar,io.pos]
  when "mem_unbyte"
    io.getbyte
    io.ungetbyte(n)
    [io.pos,io.read,io.string]
  when "mem_unchar"
    io.getc
    io.ungetc("é")
    [io.pos,io.read,io.rewind,io.read]
  when "mem_lines"
    [io.gets("\n",n),io.lineno,io.readlines(chomp:true),io.lineno]
  when "mem_each"
    a=io.each_line("").to_a
    io.rewind
    b=io.each_char.to_a
    io.rewind
    [a,b,io.each_byte.to_a]
  when "mem_read_end"
    [io.readbyte,io.readline,io.eof?]
  end

end
