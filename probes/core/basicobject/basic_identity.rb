# targets: BasicObject#! BasicObject#!= BasicObject#== BasicObject#__id__ Kernel#object_id Kernel#eql? Kernel#hash Kernel#<=> Kernel#!~
x = Object.new
[x, x.dup, nil, false].each do |y|
  p [:value, !y, x == y, x != y, x.eql?(y), x <=> y]
  p [:identity, x.__id__ == y.__id__, x.object_id == y.object_id]
end
p [:stable, x.hash == x.hash, x.__id__ == x.object_id]
begin
  x !~ nil
rescue NoMethodError => e
  p [:missing, e.class, e.name]
end
class SampleMatch
  def =~(other)
    other ? 0 : nil
  end
end
p [:match, SampleMatch.new !~ 1, SampleMatch.new !~ nil]
