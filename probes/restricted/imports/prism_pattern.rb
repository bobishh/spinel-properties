# targets: Prism::Pattern#compile Prism::Pattern#query Prism::Pattern#scan
require "rubygems"
require "prism"
require "prism/pattern"
root = Prism.parse("count(1, 2); count(2)").value
pattern = Prism::Pattern.new("IntegerNode")
matcher = pattern.compile
p [pattern.query, matcher.call(root), pattern.scan(root).map { |node| node.location.start_offset }]
begin
  Prism::Pattern.new("[").compile
rescue Prism::Pattern::CompilationError => error
  p error.class
end
