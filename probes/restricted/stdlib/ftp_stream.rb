# targets: Net::FTP#acct Net::FTP#login Net::FTP::BufferedSSLSocket#send Net::FTP::BufferedSSLSocket#shutdown
require "net/ftp"
require "stringio"

class FTPStream < StringIO
  def write_nonblock(data, exception: true)
    p data.chomp
    data.bytesize
  end

  def stop
    close_write
    :stopped
  end
end
reply = FTPStream.new("220 Ready\r\n331 More\r\n230 Ready\r\n200 Type\r\n200 Account\r\n")
ftp = Net::FTP.new
ftp.set_socket(Net::FTP::BufferedSocket.new(reply))
p [ftp.login("sample", "demo"), ftp.welcome, ftp.acct("sample"), ftp.lastresp]
out = FTPStream.new(+"")
stream = Net::FTP::BufferedSSLSocket.new(out)
p [stream.send("line", 0), out.string, stream.shutdown, out.closed_write?]
