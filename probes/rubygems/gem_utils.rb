# targets: Gem.deflate Gem::Util.gunzip Gem::Util.gzip Gem::Util.inflate Gem::Util.deep_dup Gem::Util.correct_for_windows_path
require "rubygems"
require "rubygems/util"
u = Gem::Util
["", "abc\x00\xff".b].each do |data|
  p [:roundtrip, u.gunzip(u.gzip(data)) == data, u.inflate(Gem.deflate(data)) == data]
end
begin
  u.gunzip("broken")
rescue Zlib::GzipFile::Error => e
  p [:invalid, e.class]
end
item = {a: [[+"demo"]]}
copy = u.deep_dup(item)
copy[:a].first.first << "!"
p [:copy, item, copy]
["/C:/lib", "/tmp/lib", "Z:/test"].each { |v| p [v,u.correct_for_windows_path(v)] }
