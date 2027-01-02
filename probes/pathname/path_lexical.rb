# targets: Pathname#cleanpath Pathname#root? Pathname#absolute? Pathname#relative? Pathname#split Pathname#basename Pathname#dirname Pathname#extname Pathname#parent Pathname#to_s Pathname#to_path
require "pathname"
["", ".", "..", "/", "///", "a//b/../c/", ".hidden", ".a.b", "a."].each do |text|
  x = Pathname.new(text)
  clean = x.cleanpath
  p [:shape, x.to_s, x.to_path, x.relative?, x.absolute?, x.root?]
  p [:names, x.basename, x.dirname, x.extname, x.split, x.parent]
  p [:clean, clean, clean.cleanpath == clean, x.cleanpath(true)]
end
begin
  Pathname.new("a\0b")
rescue ArgumentError => e
  p [:nul, e.class]
end
