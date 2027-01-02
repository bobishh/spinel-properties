# targets: Gem::Source::SpecificFile#<=> Gem::Source::SpecificFile#download Gem::Source::SpecificFile#fetch_spec Gem::Source::SpecificFile#load_specs Gem::Source::SpecificFile#path Gem::Source::SpecificFile#pretty_print Gem::Source::SpecificFile#spec
require "rubygems"
require "pp"
s = Gem::Source::SpecificFile.allocate
a = Gem::Specification.new("fixture","1.0")
b = Gem::Specification.new("fixture","2.0")
s.instance_variable_set(:@spec,a)
s.instance_variable_set(:@name,a.name_tuple)
s.instance_variable_set(:@path,"fixture.gem")
p [:source, s.spec == a, s.path, s.load_specs.map(&:full_name), s <=> s.dup]
p [:lookup, s.fetch_spec(a.name_tuple).full_name, s.download(a)]
begin
  s.fetch_spec(b.name_tuple)
rescue Gem::Exception => e
  p [:missing, e.class]
end
begin
  s.download(b)
rescue Gem::Exception => e
  p [:mismatch, e.class]
end
q = PP.new(out = +"")
s.pretty_print(q)
q.flush
p [:display, out.include?(s.path)]
