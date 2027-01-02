# targets: Gem::Package#digest Gem::SecureRandom.bytes Gem::SecureRandom.gen_random Gem::Security.create_digest Gem::Security.email_to_name
require "rubygems/vendored_securerandom"
require "rubygems/security"
require "rubygems/package"
require "stringio"
p [Gem::SecureRandom.bytes(8).bytesize,Gem::SecureRandom.gen_random(0).bytesize]
p Gem::Security.email_to_name("a+b@example.invalid").to_a.map { |entry| entry.take(2) }
digest=Gem::Security.create_digest
p [digest.name,digest.digest_length]
archive=Gem::Package.new("empty.gem")
archive.instance_variable_set(:@checksums,{"SHA256"=>{}})
entry=StringIO.new("sample")
def entry.full_name
  "sample.txt"
end
p [archive.digest(entry).fetch("SHA256").fetch("sample.txt").digest_length,entry.pos]
