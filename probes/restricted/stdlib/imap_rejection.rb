# targets: Net::IMAP#starttls
require "rubygems"
require "net/imap"
require "stringio"

class RejectedIMAP < Net::IMAP
  def sent
    @sock.string.lines.drop(1).map { |line| line.split[1] }
  end

  private

  def tcp_socket(host, port)
    StringIO.new(+"* OK IMAP fixture ready\r\n")
  end

  def start_receiver_thread
    Thread.current
  end

  def build_ssl_ctx(options)
    false
  end

  def get_tagged_response(tag, cmd, timeout = nil)
    @tagged_responses[tag] = @parser.parse("#{tag} NO Unsupported\r\n")
    super
  end
end

client = RejectedIMAP.new("fixture.invalid")
# Bypass the prepended DeprecatedClientOptions method to observe the defining owner.
starttls = client.public_method(:starttls).super_method
raise unless starttls.owner == Net::IMAP
begin
  starttls.call
  raise "expected rejection"
rescue Net::IMAP::NoResponseError => error
  p [starttls.owner, error.class, client.sent]
end
