# targets: OpenSSL::SSL::SSLContext#options OpenSSL::SSL::SSLContext#options= OpenSSL::SSL::SSLContext#security_level OpenSSL::SSL::SSLContext#security_level= OpenSSL::SSL::SSLContext#verify_depth OpenSSL::SSL::SSLContext#verify_depth= OpenSSL::SSL::SSLContext#verify_hostname OpenSSL::SSL::SSLContext#verify_hostname= OpenSSL::SSL::SSLContext#verify_mode OpenSSL::SSL::SSLContext#verify_mode= OpenSSL::SSL::SSLContext#verify_callback OpenSSL::SSL::SSLContext#verify_callback= OpenSSL::SSL::SSLContext#min_version= OpenSSL::SSL::SSLContext#max_version= OpenSSL::SSL::SSLContext#ciphers OpenSSL::SSL::SSLContext#ciphers= OpenSSL::SSL::SSLContext#ciphersuites= OpenSSL::SSL::SSLContext#sigalgs= OpenSSL::SSL::SSLContext#client_sigalgs= OpenSSL::SSL::SSLContext#ecdh_curves= OpenSSL::SSL::SSLContext#groups= OpenSSL::SSL::SSLContext#set_params OpenSSL::SSL::SSLContext#setup OpenSSL::SSL::SSLContext#freeze OpenSSL::SSL::SSLContext#cert_store OpenSSL::SSL::SSLContext#cert_store= OpenSSL::SSL::SSLContext#enable_fallback_scsv OpenSSL::SSL::SSLContext#ssl_version=
require "openssl"

ssl = OpenSSL::SSL
context = ssl::SSLContext.new
store = OpenSSL::X509::Store.new
context.cert_store = store
context.set_params
begin
  context.ssl_version = :unknown
rescue ArgumentError => error
  p error.class
end
context.options = context.options | ssl::OP_NO_COMPRESSION
context.verify_mode = ssl::VERIFY_PEER
context.verify_hostname = true
context.verify_depth = 4
context.security_level = [context.security_level, 2].max
context.min_version = ssl::TLS1_2_VERSION
context.max_version = ssl::TLS1_3_VERSION
context.ciphers = "ECDHE-RSA-AES256-GCM-SHA384"
context.ciphersuites = "TLS_AES_256_GCM_SHA384"
context.sigalgs = "rsa_pss_rsae_sha256"
context.client_sigalgs = "rsa_pss_rsae_sha256"
context.ecdh_curves = "P-256"
context.groups = "X25519:P-256"
context.enable_fallback_scsv
callback = proc { |valid, state| valid }
context.verify_callback = callback
p [context.verify_mode, context.verify_hostname, context.verify_depth,
   context.verify_callback.equal?(callback), context.cert_store.equal?(store)]
p [context.security_level, context.options & ssl::OP_NO_COMPRESSION != 0,
   context.ciphers.map(&:first)]
p [context.setup, context.frozen?, context.freeze.equal?(context)]
begin
  context.verify_depth = 5
rescue FrozenError => error
  p [error.class, context.verify_depth]
end
