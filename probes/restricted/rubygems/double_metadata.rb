# targets: Gem::Security.get_public_key Gem::Security::Signer#key= Gem::Security::Signer#cert_chain= Gem::Security::Signer#key Gem::Security::Signer#cert_chain Gem::Security::Signer#digest_algorithm Gem::Security::Signer#digest_name Gem::Security::Signer#options Gem::Security::Signer#extract_name Gem::Security::Signer#load_cert_chain Gem::Security.trust_dir Gem::Security::TrustDir#dir Gem::Security::TrustDir#each_certificate Gem::Security.trusted_certificates Gem::Commands::CertCommand#list_certificates_matching Gem::Commands::CertCommand#remove_certificates_matching Gem::Security::TrustDir#load_certificate Gem::Security::TrustDir#verify Gem::Security::TrustDir#trust_cert Gem::Commands::CertCommand#add_certificate Gem::Security::TrustDir#name_path Gem::Security::TrustDir#cert_path Gem::Security::TrustDir#issuer_of Gem::Security.write
require "rubygems"
require "rubygems/commands/cert_command"
require "rubygems/package"
require "stringio"
require "fileutils"
def Gem.default_key_path
  File.expand_path("missing.key")
end
def Gem.default_cert_path
  File.expand_path("missing.cert")
end
def Gem.user_home
  File.expand_path("fixture")
end
class FixtureFormatter
  def hexdigest(name)
    raise unless name == "sample"
    "fixture"
  end
end
module Gem::Security
  def self.create_digest(*)
    FixtureFormatter.new
  end
end
entry = Struct.new(:subject, :extensions, :public_key, :issuer).new("sample", [], nil, "sample")
p Gem::Security.get_public_key(entry)
metadata = Gem::Security::Signer.new(nil, [], nil, expiration_length_days: 12)
metadata.key = nil
metadata.cert_chain = []
p metadata.key, metadata.cert_chain, metadata.digest_algorithm.class.name, metadata.digest_name, metadata.options[:expiration_length_days]
p metadata.extract_name(entry), metadata.load_cert_chain
dir = Gem::Security.trust_dir
p dir.dir == File.expand_path("fixture/.gem/trust")
p dir.each_certificate.to_a, Gem::Security.trusted_certificates.to_a
command = Gem::Commands::CertCommand.new
command.handle_options([])
p command.list_certificates_matching("absent"), command.remove_certificates_matching("absent")
begin
  dir.load_certificate("missing.cert") # outcome Errno::ENOENT
rescue Errno::ENOENT => error
  p error.class.name
end
FileUtils.mkdir_p(File.dirname(dir.dir))
File.write(dir.dir, "file")
begin
  dir.verify # outcome Gem::Security::Exception
rescue Gem::Security::Exception => error
  p error.message.include?("not a directory")
end
begin
  dir.trust_cert(entry) # outcome Gem::Security::Exception
rescue Gem::Security::Exception => error
  p error.message.include?("not a directory")
end
begin
  command.add_certificate(entry) # outcome Gem::Security::Exception
rescue Gem::Security::Exception => error
  p error.message.include?("not a directory")
end
p File.read(dir.dir)
p File.basename(dir.name_path("sample")), File.basename(dir.cert_path(entry)), dir.issuer_of(entry)
sample = Object.new
def sample.to_pem
  "sample text"
end
Gem::Security.write(sample, "sample.txt")
p File.read("sample.txt"), File.stat("sample.txt").mode & 0777
