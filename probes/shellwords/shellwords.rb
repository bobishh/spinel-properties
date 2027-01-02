# targets: Shellwords.escape Shellwords.join Shellwords.shellescape Shellwords.shelljoin Shellwords.shellsplit Shellwords.shellwords Shellwords.split
require "shellwords"
["", "two words", "newline\n", "sp ace\\x", "dollar $", "'x'"].each do |word|
  line=Shellwords.join([word,""])
  p [Shellwords.escape(word),Shellwords.shellescape(word),Shellwords.split(line),Shellwords.shellsplit(line),Shellwords.shellwords(line),Shellwords.shelljoin([word])]
end
begin
  Shellwords.split("'unclosed")
rescue ArgumentError => e
  p e.class
end
