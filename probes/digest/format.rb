# targets: Digest.const_missing Digest.hexencode Digest::Base#<< Digest::Base#block_length Digest::Base#digest_length Digest::Base#reset Digest::Base#update Digest::Class.base64digest Digest::Class.digest Digest::Class.file Digest::Class.hexdigest Digest::SHA2#<< Digest::SHA2#block_length Digest::SHA2#digest_length Digest::SHA2#inspect Digest::SHA2#reset Digest::SHA2#update Digest::Instance#length Digest::Instance#size Digest::Instance#digest! Digest::Instance#digest Digest::Instance#hexdigest Digest::Instance#hexdigest! Digest::Instance#to_s Digest::Instance#file Digest::Instance#new Digest::Instance#inspect Digest::Instance#== Digest::Instance#base64digest Digest::Instance#base64digest!
require "digest"
require "digest/sha2"
p Digest.hexencode("a\x00\xff".b)
File.write("sample.txt","abc")
k=Digest::SHA256
p [k.digest("abc").bytesize,k.hexdigest("abc"),k.base64digest("abc"),k.file("sample.txt").hexdigest]
[k.new,Digest::SHA2.new].each do |d|
 p [d.block_length,d.digest_length,d.size,d.length,d.new.class]
 d.update("a")
 d << "bc"
 p [d==k.hexdigest("abc"),d.digest.bytesize,d.inspect,d.to_s,d.base64digest,d.base64digest!]
 p [d.file("sample.txt").hexdigest!,d.digest!.size,d.reset.equal?(d)]
end
begin
 Digest.const_missing(:FixtureMissing)
rescue LoadError,NameError => e
 p e.class
end
