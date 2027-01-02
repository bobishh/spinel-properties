# targets: OpenSSL::SSL::SSLSocket#alpn_protocol OpenSSL::SSL::SSLSocket#cert OpenSSL::SSL::SSLSocket#cipher OpenSSL::SSL::SSLSocket#client_ca OpenSSL::SSL::SSLSocket#close_read OpenSSL::SSL::SSLSocket#close_write OpenSSL::SSL::SSLSocket#context OpenSSL::SSL::SSLSocket#hostname OpenSSL::SSL::SSLSocket#hostname= OpenSSL::SSL::SSLSocket#io OpenSSL::SSL::SSLSocket#npn_protocol OpenSSL::SSL::SSLSocket#pending OpenSSL::SSL::SSLSocket#ssl_version OpenSSL::SSL::SSLSocket#state OpenSSL::SSL::SSLSocket#sync_close OpenSSL::SSL::SSLSocket#sync_close= OpenSSL::SSL::SSLSocket#sysclose OpenSSL::SSL::SSLSocket#to_io
require "openssl"

# A local pipe satisfies the IO contract. No connection or handshake takes place.
IO.pipe do |reader, writer|
  context = OpenSSL::SSL::SSLContext.new
  context.verify_mode = OpenSSL::SSL::VERIFY_PEER
  stream = OpenSSL::SSL::SSLSocket.new(reader, context)
  stream.hostname = "maple.example"
  p [stream.context.equal?(context), stream.io.equal?(reader), stream.to_io.equal?(reader), stream.hostname]
  p [stream.state, stream.pending, stream.ssl_version, stream.cipher, stream.cert, stream.client_ca]
  p [stream.alpn_protocol, stream.npn_protocol]
  stream.sync_close = true
  p [stream.sync_close, stream.close_read, stream.close_write, reader.closed?]
  stream.sysclose
  p reader.closed?
end
