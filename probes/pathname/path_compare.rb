# targets: Pathname#== Pathname#=== Pathname#<=> Pathname#eql? Pathname#hash Pathname#inspect Pathname#freeze
require "pathname"
x = Pathname.new("a/b")
[Pathname.new("a/b"), Pathname.new("a//b"), Pathname.new("a.b"), "a/b"].each do |y|
  p [:compare, x == y, x === y, x <=> y, x.eql?(y)]
end
p [:same, x.hash == Pathname.new("a/b").hash, x.inspect]
p [:freeze, x.freeze.equal?(x), x.frozen?, x.freeze.frozen?]
