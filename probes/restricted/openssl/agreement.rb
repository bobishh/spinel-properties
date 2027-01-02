# targets: OpenSSL::PKey.generate_parameters OpenSSL::PKey.generate_key OpenSSL::PKey::PKey#derive OpenSSL::PKey::DH#compute_key OpenSSL::PKey::DH#generate_key! OpenSSL::PKey::DH#set_key OpenSSL::PKey::DH#set_pqg
require "openssl"

params = OpenSSL::PKey.generate_parameters("DH", "group" => "ffdhe2048")
client = OpenSSL::PKey.generate_key(params)
server = OpenSSL::PKey.generate_key(params)
peer = OpenSSL::PKey.read(client.public_to_der)
shared = server.derive(peer)
p [params.params_ok?, !shared.empty?, client.compute_key(server.pub_key) == shared]

begin
  params.generate_key!
rescue OpenSSL::PKey::PKeyError => e
  p [:generate_key, e.class]
end
begin
  client.set_key(client.pub_key, client.priv_key)
rescue OpenSSL::PKey::PKeyError => e
  p [:set_key, e.class]
end
begin
  client.set_pqg(client.p, client.q, client.g)
rescue OpenSSL::PKey::PKeyError => e
  p [:set_pqg, e.class]
end
