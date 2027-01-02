# targets: Net::FTP#abort Net::FTP#chdir Net::FTP#connect Net::FTP#delete Net::FTP#features Net::FTP#getdir Net::FTP#help Net::FTP#literal Net::FTP#mdtm Net::FTP#mkdir Net::FTP#mlst Net::FTP#mtime Net::FTP#noop Net::FTP#option Net::FTP#pwd Net::FTP#quit Net::FTP#quote Net::FTP#rename Net::FTP#rmdir Net::FTP#sendcmd Net::FTP#set_socket Net::FTP#site Net::FTP#size Net::FTP#status Net::FTP#system Net::FTP#voidcmd Net::FTP.open Net::FTP::BufferedSocket#addr Net::FTP::BufferedSocket#local_address Net::FTP::BufferedSocket#peeraddr Net::FTP::BufferedSocket#remote_address Net::FTP::BufferedSocket#send Net::FTP::BufferedSocket#shutdown
require "net/ftp"
require "stringio"

class ReplyStream < StringIO
  attr_reader :sent

  def initialize(*lines)
    super(lines.join("\r\n") + "\r\n")
    @sent = +""
  end

  def write_nonblock(data, exception: true)
    @sent << data
    data.bytesize
  end

  def send(data, flags)
    @sent << data
    data.bytesize
  end

  def local_address
    "local"
  end

  def remote_address
    "peer"
  end

  def addr
    [local_address, 123]
  end

  def peeraddr
    [remote_address, 21]
  end

  def shutdown(how)
    p [:shutdown, how == Socket::SHUT_WR]
    0
  end
end

class MemoryFTP < Net::FTP
  private

  def open_socket(host, port)
    ReplyStream.new("220 Ready")
  end
end

ftp = MemoryFTP.open("example.invalid") { |c| p [:open, c.closed?, c.lastresp]; c }
p [:finished, ftp.closed?]
ftp.connect("example.invalid")
p [:connected, ftp.closed?, ftp.lastresp]
ftp.close

stream = ReplyStream.new(
  "220 Ready", "215 UNIX", "211-Extensions", " UTF8", " SIZE", "211 End",
  "200 OK", "214 Help", "211 Ready", "226 Aborted",
  '257 "/"', '257 "/"', '257 "/docs"', "250 OK", "350 Ready", "250 OK",
  "213 23", "213 20240102030405", "213 20240102030405",
  "250-Entry", " type=file;size=23; a.txt", "250 End", "250 OK", "250 OK", "250 OK",
  "200 OK", "200 OK", "200 OK", "200 OK", "200 OK", "200 OK", "550 Missing", "221 Bye"
)
io = Net::FTP::BufferedSocket.new(stream)
ftp.set_socket(io)
p [:addresses, io.addr, io.peeraddr, io.local_address, io.remote_address]
p [:service, ftp.system, ftp.features, ftp.option("UTF8", "ON"), ftp.help("SIZE"), ftp.status, ftp.abort]
p [:dirs, ftp.pwd, ftp.getdir, ftp.mkdir("docs"), ftp.chdir("docs"), ftp.rename("a", "a.txt")]
p [:metadata, ftp.size("a.txt"), ftp.mdtm("a.txt"), ftp.mtime("a.txt").to_i]
entry = ftp.mlst("a.txt")
p [:entry, entry.pathname, entry.type, entry.size]
p [:cleanup, ftp.delete("a.txt"), ftp.chdir(".."), ftp.rmdir("docs")]
p [:raw, ftp.noop, ftp.site("HELP"), ftp.sendcmd("NOOP"), ftp.voidcmd("NOOP"), ftp.quote("NOOP"), ftp.literal("NOOP")]
begin
  ftp.size("missing")
rescue Net::FTPPermError => e
  p [:missing, e.class, ftp.lastresp]
end
p [:quit, ftp.quit, ftp.lastresp, io.send("end", 0), io.shutdown(Socket::SHUT_WR), stream.sent.lines.map(&:chomp)]
io.close
