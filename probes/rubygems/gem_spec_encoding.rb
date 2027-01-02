# targets: Gem::Specification#encode_with Gem::Specification#init_with Gem::Specification#yaml_initialize Gem::Specification#pretty_print Gem::Specification#abbreviate Gem::Specification#to_ruby Gem::Specification#to_ruby_for_cache Gem::Specification#for_cache Gem::Specification#conflicts_when_loaded_with? Gem::Specification#flatten_require_paths Gem::Specification#missing_extensions?
require "rubygems"
require "pp"
class Coder
  attr_reader :map
  def initialize; @map = {}; end
  def tag; nil; end
  def add(k,v); @map[k] = v; end
end
k = Gem::Specification
s = k.new("demo", "1.2")
s.authors = ["Sam"]
s.summary = "fixed sample"
s.date = "2024-02-29"
s.files = ["lib/demo.rb"]
s.flatten_require_paths
c = Coder.new
s.encode_with(c)
a = k.new
a.init_with(c)
b = k.new
b.yaml_initialize(nil, c.map)
p [:encoded, c.map.key?("files"), a.full_name, b.full_name, a.date == s.date, b.files, s.missing_extensions?]
q = PP.new(out = +"")
s.pretty_print(q)
q.flush
p [:rendered, out.include?("demo"), s.to_ruby.include?("lib/demo.rb"), s.to_ruby_for_cache.include?("lib/demo.rb")]
d = k.new("consumer","1")
d.add_dependency("demo","> 2")
p [:conflicts, s.conflicts_when_loaded_with?([]), s.conflicts_when_loaded_with?([d])]
p [:cache, s.for_cache.files, s.files]
s.abbreviate
p [:short, s.files, s.test_files]
