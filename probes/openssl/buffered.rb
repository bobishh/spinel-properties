# targets: OpenSSL::Buffering#<< OpenSSL::Buffering#close OpenSSL::Buffering#each_byte OpenSSL::Buffering#each_line OpenSSL::Buffering#eof OpenSSL::Buffering#eof? OpenSSL::Buffering#flush OpenSSL::Buffering#getbyte OpenSSL::Buffering#getc OpenSSL::Buffering#gets OpenSSL::Buffering#print OpenSSL::Buffering#printf OpenSSL::Buffering#puts OpenSSL::Buffering#read OpenSSL::Buffering#read_nonblock OpenSSL::Buffering#readbyte OpenSSL::Buffering#readchar OpenSSL::Buffering#readline OpenSSL::Buffering#readlines OpenSSL::Buffering#readpartial OpenSSL::Buffering#sync OpenSSL::Buffering#sync= OpenSSL::Buffering#ungetc OpenSSL::Buffering#write OpenSSL::Buffering#write_nonblock
require "openssl"

class StreamDefaults
  def sync = true
end

class TextStream
  include OpenSSL::Buffering
  attr_reader :output, :closed

  def initialize(text)
    @io = StreamDefaults.new
    super()
    @input = text.b
    @output = String.new
    @closed = false
  end

  def sysread(size, buffer = nil)
    raise EOFError if @input.empty?
    chunk = @input.slice!(0, [size, 4].min)
    buffer ? buffer.replace(chunk) : chunk
  end

  def sysread_nonblock(size, buffer = nil, exception: true)
    return nil if @input.empty? && !exception
    sysread(size, buffer)
  end

  def syswrite(text)
    chunk = text.byteslice(0, 3)
    @output << chunk
    chunk.bytesize
  end

  def syswrite_nonblock(text, exception: true)
    syswrite(text)
  end

  def sysclose
    @closed = true
    nil
  end
end

stream = TextStream.new("red|blue|green")
p [stream.gets("|", 2), stream.gets("|", chomp: true), stream.readline("|"), stream.readlines("|")]
begin
  stream.readline
rescue EOFError => error
  p error.class
end
lines = []
TextStream.new("one\ntwo\nend").each_line { |line| lines << line }
p lines

bytes = TextStream.new("ABCDEF")
p [bytes.eof?, bytes.getc, bytes.getbyte, bytes.readchar, bytes.readbyte]
bytes.ungetc(90)
tail = []
bytes.each_byte { |byte| tail << byte }
p [tail, bytes.eof, bytes.read(0), bytes.read(1), bytes.read]

src = TextStream.new("abcdefgh")
buffer = +"old"
p [src.read(1), src.readpartial(2, buffer).equal?(buffer), buffer]
p [src.read_nonblock(5, buffer).equal?(buffer), buffer]
p [src.read_nonblock(4), src.read_nonblock(1, exception: false)]

dst = TextStream.new("")
dst.sync = false
p [dst.write("a", "bc"), (dst << "d").equal?(dst), dst.output]
p [dst.print(1, 2), dst.printf("-%02d-", 3), dst.puts("end", "next\n")]
p [dst.flush.equal?(dst), dst.sync, dst.output]
dst << "!"
p [dst.write_nonblock("12345", exception: false), dst.output]
dst.write("last")
p [dst.closed, dst.close, dst.closed, dst.output]
