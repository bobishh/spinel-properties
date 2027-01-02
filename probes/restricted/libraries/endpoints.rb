# targets: DRb::DRbSSLSocket#accept DRb::DRbSSLSocket#close DRb::DRbSSLSocket#stream DRb::DRbSSLSocket.open DRb::DRbSSLSocket.open_server DRb::DRbSSLSocket.parse_uri DRb::DRbSSLSocket.uri_option DRb::DRbSSLSocket::SSLConfig#[] DRb::DRbUNIXSocket#accept DRb::DRbUNIXSocket#close DRb::DRbUNIXSocket#set_sockopt DRb::DRbUNIXSocket.open DRb::DRbUNIXSocket.open_server DRb::DRbUNIXSocket.parse_uri DRb::DRbUNIXSocket.uri_option
require "drb/unix"
require "drb/ssl"
[DRb::DRbUNIXSocket,DRb::DRbSSLSocket].each do |type|
  url=type==DRb::DRbUNIXSocket ? "drbunix:local?test" : "drbssl://example.invalid:123?test"
  p [type.parse_uri(url),type.uri_option(url,{})]
  begin
    type.open("bad",{})
  rescue DRb::DRbBadScheme => e
    p e.class
  end
  begin
    type.open_server("bad",{})
  rescue DRb::DRbBadScheme => e
    p e.class
  end
end
class InertUnix < DRb::DRbUNIXSocket
  def accept_or_shutdown
    nil
  end
end
class InertTLS < DRb::DRbSSLSocket
  def accept_or_shutdown
    nil
  end
end
u=InertUnix.allocate
p [u.accept,u.set_sockopt(nil),u.close]
s=InertTLS.allocate
s.instance_variable_set(:@shutdown_pipe_r,File.open("pipe","w"))
s.instance_variable_set(:@shutdown_pipe_w,File.open("pipe","w"))
p [s.accept,s.stream,s.close]
config=DRb::DRbSSLSocket::SSLConfig.new({})
p config[:SSLVerifyMode]
