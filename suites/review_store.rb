class StoreProbe
  attr_accessor :a, :b
end
def stored(a, b)
  obj = StoreProbe.new
  obj.a = [:bar, a]
  obj.b = obj.a.map { |x| x.inspect }
  obj.a = obj.a + obj.b
  obj.b << b
end
def trace(family, op, a, b, k)
  stored(a, b)
end
