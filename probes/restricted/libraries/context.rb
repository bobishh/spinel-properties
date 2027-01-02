# targets: DRb::DRbSSLSocket::SSLConfig#accept DRb::DRbSSLSocket::SSLConfig#connect DRb::DRbSSLSocket::SSLConfig#setup_certificate DRb::DRbSSLSocket::SSLConfig#setup_ssl_context
require "drb/ssl"
config=DRb::DRbSSLSocket::SSLConfig
preconfigured=config.new(SSLCertificate:Object.new,SSLPrivateKey:Object.new)
p preconfigured.setup_certificate
empty=config.new({})
p empty.setup_ssl_context.class
class FixtureStream
  attr_accessor :sync
  def connect
    @mode=:outgoing
  end
  def accept
    @mode=:incoming
  end
  attr_reader :mode
end
socket=OpenSSL::SSL::SSLSocket
def socket.new(io,context)
  FixtureStream.new
end
p [empty.connect(nil).mode,empty.accept(nil).mode]
