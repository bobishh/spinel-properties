# targets: Gem::Commands::CertCommand#build_cert Gem::Commands::CertCommand#re_sign_cert Gem::Commands::CertCommand#sign Gem::Commands::CertCommand#sign_certificates Gem::Package#setup_signer Gem::Package::TarWriter#add_file_signed Gem::Security.create_cert Gem::Security.create_cert_email Gem::Security.create_cert_self_signed Gem::Security.create_digest Gem::Security.email_to_name Gem::Security.re_sign Gem::Security.sign Gem::Security::Policy#check_data Gem::Security::Signer#re_sign_key Gem::Security::Signer#sign Gem::Security::Signer.re_sign_cert
require "rubygems/security"
require "rubygems/commands/cert_command"
require "rubygems/package"
require "stringio"
def Gem.default_cert_path
  File.expand_path("absent-cert.pem")
end
def Gem.default_key_path
  File.expand_path("absent-key.pem")
end
key=OpenSSL::PKey::RSA.new(2048)
email="fixture@example.invalid"
name=Gem::Security.email_to_name(email)
draft=Gem::Security.create_cert(name,key,3600)
cert=Gem::Security.create_cert_self_signed(name,key,3600)
p [cert.verify(key.public_key),Gem::Security.create_cert_email(email,key,3600).subject==name]
p [Gem::Security.sign(draft,key,cert,3600).verify(key.public_key),Gem::Security.re_sign(cert,key,3600).subject==name]
signer=Gem::Security::Signer.new(key,[cert])
content=Gem::Security.create_digest
content.update("fixture")
signed=signer.sign(content.digest)
p Gem::Security::SigningPolicy.check_data(key.public_key,signer.digest_algorithm,signed,content)
p signer.re_sign_key
p Gem::Security::Signer.re_sign_cert(cert,"unused.pem",key)
cmd=Gem::Commands::CertCommand.new
cmd.options[:expiration_length_days]=1
cmd.options[:key]=key
cmd.options[:issuer_cert]=cert
cmd.options[:sign]=[]
cmd.build_cert(email,key)
cmd.sign("gem-public_cert.pem")
cmd.sign_certificates
p cmd.re_sign_cert(cert,"unused.pem",key)
p OpenSSL::X509::Certificate.new(File.read("gem-public_cert.pem")).verify(key.public_key)
archive=Gem::Package.new("example.gem")
archive.spec=Gem::Specification.new { |s| s.name="example"; s.version="1" }
archive.setup_signer
buffer=StringIO.new(+"")
Gem::Package::TarWriter.new(buffer) do |writer|
  writer.add_file_signed("example",0644,signer) { |out| out.write("local") }
end
p buffer.string.include?("example.sig")
