# targets: Net::FTP#list Net::FTP#dir Net::FTP#ls Net::FTP#mlsd Net::FTP#nlst Net::FTP#retrbinary Net::FTP#retrlines Net::FTP#storbinary Net::FTP#storlines Net::FTP#get Net::FTP#getbinaryfile Net::FTP#gettextfile Net::FTP#put Net::FTP#putbinaryfile Net::FTP#puttextfile
require "net/ftp"
require "stringio"

class MemoryFTP < Net::FTP
  attr_reader :data

  private

  def transfercmd(command, offset = nil)
    p [:transfer, command, offset, binary]
    text = case command
    when /^MLSD/ then "type=file;size=23; a.txt\r\ntype=dir; docs\r\n"
    when /^STOR/ then +""
    else "a\r\nbb\nlast"
    end
    @data = StringIO.new(text)
    Net::FTP::BufferedSocket.new(@data)
  end
end

ftp = MemoryFTP.new
input = StringIO.new("220 Ready\r\n" + "226 Complete\r\n" * 16)
ftp.set_socket(Net::FTP::BufferedSocket.new(input))
p [:names, ftp.nlst("docs"), ftp.list, ftp.dir("docs"), ftp.ls]
p [:entries, ftp.mlsd.map { |e| [e.pathname, e.type, e.size] }]
ftp.retrbinary("RETR a", 3) { |s| p [:chunk, s] }
ftp.retrlines("RETR b") { |line, newline| p [:line, line, newline] }
p [:download, ftp.getbinaryfile("a", nil), ftp.gettextfile("b", nil), ftp.get("a", nil)]
ftp.storbinary("STOR c", StringIO.new("ab\0cd"), 2, 1) { |chunk| p [:written, chunk] }
p [:binary, ftp.data.string, ftp.data.closed?]
ftp.storlines("STOR d", StringIO.new("one\ntwo\r\nthree"))
p [:text, ftp.data.string, ftp.data.closed?, ftp.binary]

File.open("probe.txt", "wx") { |file| file.write("one\ntwo") }
begin
  ftp.putbinaryfile("probe.txt", "bytes", 3) { |chunk| p [:bytes, chunk] }
  p [:putbinaryfile, ftp.data.string, ftp.data.closed?]
  ftp.puttextfile("probe.txt", "lines") { |line| p [:sent_line, line] }
  p [:puttextfile, ftp.data.string, ftp.data.closed?]
  ftp.put("probe.txt")
  p [:put, ftp.binary, ftp.data.string]
  ftp.binary = false
  ftp.put("probe.txt")
  p [:put, ftp.binary, ftp.data.string]
ensure
  File.delete("probe.txt")
end
