# targets: Gem::Source#<=> Gem::Source#== Gem::Source#eql? Gem::Source#hash Gem::Source#pretty_print Gem::Source#typo_squatting? Gem::Source#uri Gem::Source::Lock#<=> Gem::Source::Lock#== Gem::Source::Lock#fetch_spec Gem::Source::Lock#hash Gem::Source::Lock#uri Gem::Source::Lock#wrapped Gem::Source::Local#<=> Gem::Source::Local#inspect Gem::Source::Local#pretty_print Gem::Source::Installed#<=> Gem::Source::Installed#download Gem::Source::Installed#pretty_print Gem::Source::Vendor#<=>
require "rubygems"
require "pp"
k = Gem::Source
a = k.new("https://example.invalid/")
b = k.new("https://example.invalid/")
l = k::Local.new
i = k::Installed.new
v = k::Vendor.new("fixture")
p [:sources, a.uri.to_s, a == b, a.eql?(b), a.hash == b.hash, a.typo_squatting?("example.invalid"), a.typo_squatting?("exampl.invalid")]
p [:order, a <=> i, i <=> a, l <=> i, v <=> l, l.inspect.include?("Local"), i.download(nil,nil)]
[a,i,l].each do |o|
  q = PP.new(out = +"")
  o.pretty_print(q)
  q.flush
  p [:render, o.class, !out.empty?]
end
lock = k::Lock.new(a)
other = k::Lock.new(b)
p [:locked, lock <=> other, lock == other, lock.hash == other.hash, lock.uri.to_s, lock.wrapped == a]
class Offline
  def fetch_spec(t); [:fixture, t.name]; end
end
p [:fetch, k::Lock.new(Offline.new).fetch_spec(Gem::NameTuple.new("demo",Gem::Version.new("1"),"ruby"))]
