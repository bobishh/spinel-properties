# targets: OpenSSL::PKey::DSA.new OpenSSL::PKey::DSA#export OpenSSL::PKey::DSA#g OpenSSL::PKey::DSA#p OpenSSL::PKey::DSA#params OpenSSL::PKey::DSA#priv_key OpenSSL::PKey::DSA#private? OpenSSL::PKey::DSA#pub_key OpenSSL::PKey::DSA#public? OpenSSL::PKey::DSA#public_key OpenSSL::PKey::DSA#q OpenSSL::PKey::DSA#to_der OpenSSL::PKey::DSA#to_pem OpenSSL::PKey::DSA#to_s OpenSSL::PKey.new_raw_public_key OpenSSL::PKey::PKey#raw_public_key
require "openssl"

# Public encoding fixtures from Ruby's test/openssl/test_pkey_dsa.rb and test_pkey.rb.
dsa = OpenSSL::PKey::DSA.new(<<~PEM)
  -----BEGIN DSA PUBLIC KEY-----
  MIHfAkEAyJSJ+g+P/knVcgDwwTzC7Pwg/pWs2EMd/r+lYlXhNfzg0biuXRul8VR4
  VUC/phySExY0PdcqItkR/xYAYNMbNwJBAOoV57X0FxKO/PrNa/MkoWzkCKV/hzhE
  p0zbFdsicw+hIjJ7S6Sd/FlDlo89HQZ2FuvWJ6wGLM1j00r39+F2qbMCFQCrkhIX
  SG+is37hz1IaBeEudjB2HQJAR0AloavBvtsng8obsjLb7EKnB+pSeHr/BdIQ3VH7
  fWLOqqkzFeRrYMDzUpl36XktY6Yq8EJYlW9pCMmBVNy/dQ==
  -----END DSA PUBLIC KEY-----
PEM
p [dsa.public?, dsa.private?, dsa.priv_key.nil?, dsa.pub_key == dsa.params["pub_key"]]
p [dsa.p.num_bits, dsa.q.num_bits, dsa.g.num_bits]
p [dsa.to_pem == dsa.export, dsa.to_s == dsa.to_pem, dsa.public_key.to_der == dsa.to_der]

ed = OpenSSL::PKey.read("MCowBQYDK2VwAyEAPUAXw+hDiVqStwqnTRt+vJyYLM8uxJaMwM1V8Sr0Zgw=".unpack1("m0"))
copy = OpenSSL::PKey.new_raw_public_key("ED25519", ed.raw_public_key)
p [copy.oid, copy.compare?(ed), copy.public_to_der == ed.public_to_der]
