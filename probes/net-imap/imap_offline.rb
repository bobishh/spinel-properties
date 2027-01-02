# targets: Net::IMAP#ssl_ctx Net::IMAP#ssl_ctx_params Net::IMAP#tls_verified?
require "net/imap"
require "stringio"

class OfflineIMAP < Net::IMAP
  private

  def tcp_socket(host, port)
    StringIO.new
  end

  def start_imap_connection
    @sock.close
  end
end

client = OfflineIMAP.new("mail.invalid")
p [:disconnected, client.disconnected?, client.ssl_ctx, client.ssl_ctx_params, client.tls_verified?]
