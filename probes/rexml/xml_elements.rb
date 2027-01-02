# targets: REXML::Elements#<< REXML::Elements#[] REXML::Elements#[]= REXML::Elements#add REXML::Elements#collect REXML::Elements#delete REXML::Elements#delete_all REXML::Elements#each REXML::Elements#empty? REXML::Elements#index REXML::Elements#inject REXML::Elements#parent REXML::Elements#size REXML::Elements#to_a
require "rexml/document"
root = REXML::Element.new("r")
es = root.elements
p [:start, es.empty?, es.parent.equal?(root)]
a = es.add("a")
es << REXML::Element.new("b")
es.add("a")
p [:indices, es[1].name, es[9], es.index(a), es.size]
seen = []
es.each("a") { |e| seen << e.name }
p [:select, seen, es.collect { |e| e.name }, es.inject("") { |s,x| s + x.name }]
es[2] = REXML::Element.new("c")
p [:changed, es.to_a.map(&:name), es.delete("absent"), es.delete_all("a").size, root.to_s]
begin
  es[-1]
rescue RuntimeError => e
  p [:negative, e.class]
end
