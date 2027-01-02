# targets: Tempfile#close Tempfile#close! Tempfile#delete Tempfile#inspect Tempfile#length Tempfile#path Tempfile#size Tempfile#to_s Tempfile#unlink Tempfile.create Tempfile#open Tempfile.open
require "tempfile"
f=Tempfile.new("data", ".")
p [File.exist?(f.path), f.inspect.include?(f.path), f.to_s.class]
f.write("abc")
p [f.size,f.length]
f.close
f.open
p f.read
f.delete
p f.path
f.close!
Tempfile.open("block",".") { |file| file.unlink; p file.path }
path=Tempfile.create("owned",".") { |t| t.path }
p File.exist?(path)
