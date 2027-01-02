# targets: Net::IMAP#auth_capable? Net::IMAP#auth_mechanisms Net::IMAP#authenticate Net::IMAP#login Net::IMAP#starttls Net::IMAP::DeprecatedClientOptions#starttls
require "net/imap"
require "stringio"

class SampleIMAP < Net::IMAP
  def sent
    @sock.string.lines.drop(1).map { |line| line.split[1] }
  end

  private

  def tcp_socket(host, port)
    StringIO.new(+"* OK [CAPABILITY IMAP4rev1 AUTH=PLAIN SASL-IR] Ready\r\n")
  end

  def start_receiver_thread
    Thread.current
  end

  def get_tagged_response(tag, cmd, timeout = nil)
    reply = cmd == "STARTTLS" ? "NO Unsupported" : "OK Ready"
    @tagged_responses[tag] = @parser.parse("#{tag} #{reply}\r\n")
    super
  end
end

client = SampleIMAP.new("fixture.invalid")
p [client.auth_mechanisms, client.auth_capable?("plain"), client.auth_capable?("missing")]
begin
  client.starttls
rescue Net::IMAP::NoResponseError => e
  p [e.class, client.sent]
end
p [client.login("sample", "demo").name, client.connection_state.to_sym, client.sent]
other = SampleIMAP.new("fixture.invalid")
p [other.authenticate("PLAIN", "sample", "demo", sasl_ir: true).name,
   other.connection_state.to_sym, other.sent]
