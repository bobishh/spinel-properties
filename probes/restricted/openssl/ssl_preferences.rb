# targets: OpenSSL::SSL::SSLContext#alpn_protocols OpenSSL::SSL::SSLContext#alpn_protocols= OpenSSL::SSL::SSLContext#alpn_select_cb OpenSSL::SSL::SSLContext#alpn_select_cb= OpenSSL::SSL::SSLContext#npn_protocols OpenSSL::SSL::SSLContext#npn_protocols= OpenSSL::SSL::SSLContext#npn_select_cb OpenSSL::SSL::SSLContext#npn_select_cb= OpenSSL::SSL::SSLContext#client_cert_cb OpenSSL::SSL::SSLContext#client_cert_cb= OpenSSL::SSL::SSLContext#renegotiation_cb OpenSSL::SSL::SSLContext#renegotiation_cb= OpenSSL::SSL::SSLContext#servername_cb OpenSSL::SSL::SSLContext#servername_cb= OpenSSL::SSL::SSLContext#ca_file OpenSSL::SSL::SSLContext#ca_file= OpenSSL::SSL::SSLContext#ca_path OpenSSL::SSL::SSLContext#ca_path= OpenSSL::SSL::SSLContext#cert OpenSSL::SSL::SSLContext#cert= OpenSSL::SSL::SSLContext#client_ca OpenSSL::SSL::SSLContext#client_ca= OpenSSL::SSL::SSLContext#extra_chain_cert OpenSSL::SSL::SSLContext#extra_chain_cert= OpenSSL::SSL::SSLContext#key OpenSSL::SSL::SSLContext#key=
require "openssl"

context = OpenSSL::SSL::SSLContext.new
context.alpn_protocols = ["h2", "http/1.1"]
context.npn_protocols = ["http/1.1"]
context.alpn_select_cb = proc { |protocols| (context.alpn_protocols & protocols).first }
context.npn_select_cb = proc { |protocols| (context.npn_protocols & protocols).first }
p [context.alpn_select_cb.call(["http/1.1", "h2"]), context.npn_select_cb.call(["h2"])]
client = proc { |socket| nil }
renegotiation = proc { |socket| raise "Unexpected renegotiation" }
server = proc { |socket, name| context if name == "maple.example" }
context.client_cert_cb = client
context.renegotiation_cb = renegotiation
context.servername_cb = server
p [context.client_cert_cb.equal?(client), context.renegotiation_cb.equal?(renegotiation),
   context.servername_cb.equal?(server)]
context.ca_file = "garden.pem"
context.ca_path = "garden"
cert = OpenSSL::X509::Certificate.new
cert.subject = OpenSSL::X509::Name.parse("/CN=Maple")
context.cert = cert
context.client_ca = [cert]
context.extra_chain_cert = []
context.key = nil
p [context.ca_file, context.ca_path, context.cert.subject.to_s, context.key.nil?,
   context.client_ca.first.equal?(cert), context.extra_chain_cert]
