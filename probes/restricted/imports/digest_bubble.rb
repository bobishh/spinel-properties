# targets: Digest.bubblebabble Digest::Class.bubblebabble Digest::Instance#bubblebabble
require "rubygems"
require "digest/bubblebabble"
require "digest/sha2"
text = "sample"
digest = Digest::SHA256.new
digest.update(text)
encoded = Digest.bubblebabble(digest.digest)
p [:bytes, Digest.bubblebabble(""), Digest.bubblebabble("a\0b")]
p [:same, Digest::SHA256.bubblebabble(text) == encoded, digest.bubblebabble == encoded]
