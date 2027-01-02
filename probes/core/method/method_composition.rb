# targets: Method#<< Method#>> Method#=== Method#[] Method#curry
class ComposeSample
  def add(x, y)
    x + y
  end
  def double(n)
    n * 2
  end
end
r = ComposeSample.new
add = r.method(:add)
double = r.method(:double)
p [:direct, double === 4, add[2, 3], add.curry[2][3]]
p [:chain, (add >> double).call(3, 4), (double << add).call(3, 4)]
p [:order, (double >> add.curry[1]).call(3), (double << add.curry[1]).call(3)]
begin
  add.curry(3)
rescue ArgumentError => e
  p [:arity, e.class]
end
begin
  double >> nil
rescue TypeError => e
  p [:missing, e.class]
end
