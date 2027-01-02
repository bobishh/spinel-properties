# targets: Gem.load_yaml Gem.load_safe_marshal Gem::Specification#_dump Gem::Specification._load Gem::Specification#to_yaml Gem::Specification.from_yaml
require "rubygems"
Gem.load_yaml
Gem.load_safe_marshal
k = Gem::Specification
s = k.new("demo", "2.1")
s.summary = "a < b"
s.date = "2024-01-02"
s.add_dependency("part",">= 2")
a = k._load(s._dump(-1))
b = k.from_yaml(s.to_yaml)
[a,b].each { |x| p [x.full_name, x.date == s.date, x.summary, x.dependencies.map(&:to_s)] }
