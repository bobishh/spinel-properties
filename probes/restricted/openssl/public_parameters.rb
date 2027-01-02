# targets: OpenSSL::PKey::DH.new OpenSSL::PKey::DH#export OpenSSL::PKey::DH#g OpenSSL::PKey::DH#p OpenSSL::PKey::DH#params OpenSSL::PKey::DH#params_ok? OpenSSL::PKey::DH#priv_key OpenSSL::PKey::DH#private? OpenSSL::PKey::DH#pub_key OpenSSL::PKey::DH#public? OpenSSL::PKey::DH#public_key OpenSSL::PKey::DH#q OpenSSL::PKey::DH#to_der OpenSSL::PKey::DH#to_pem OpenSSL::PKey::DH#to_s OpenSSL::SSL::SSLContext#tmp_dh= OpenSSL::SSL::SSLContext#tmp_dh_callback OpenSSL::SSL::SSLContext#tmp_dh_callback=
require "openssl"

# Public parameters from Ruby's test/openssl/fixtures/pkey/dh2048_ffdhe2048.pem.
params = OpenSSL::PKey::DH.new(<<~PEM)
  -----BEGIN DH PARAMETERS-----
  MIIBCAKCAQEA//////////+t+FRYortKmq/cViAnPTzx2LnFg84tNpWp4TZBFGQz
  +8yTnc4kmz75fS/jY2MMddj2gbICrsRhetPfHtXV/WVhJDP1H18GbtCFY2VVPe0a
  87VXE15/V8k1mE8McODmi3fipona8+/och3xWKE2rec1MKzKT0g6eXq8CrGCsyT7
  YdEIqUuyyOP7uWrat2DX9GgdT0Kj3jlN9K5W7edjcrsZCwenyO4KbXCeAvzhzffi
  7MA0BM0oNC9hkXL+nOmFg/+OTxIy7vKBg8P+OxtMb61zO7X8vC7CIAXFjvGDfRaD
  ssbzSibBsu/6iGtCOGEoXJf//////////wIBAg==
  -----END DH PARAMETERS-----
PEM
p [params.params_ok?, params.p.num_bits, params.g.to_i, params.q == params.params["q"]]
p [params.public?, params.private?, params.priv_key.nil?, params.pub_key.nil?]
p [params.public_key.to_der == params.to_der, params.export == params.to_pem, params.to_s == params.to_pem]
context = OpenSSL::SSL::SSLContext.new
context.tmp_dh = params
callback = proc { params }
context.tmp_dh_callback = callback
p context.tmp_dh_callback.equal?(callback)
