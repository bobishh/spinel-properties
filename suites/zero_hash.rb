ZeroTuple = Struct.new(:x, :y)
ZeroPoint = Data.define(:x, :y)

def trace(family, op, a, b, k)
  x = k.even? ? 0.0 : -0.0
  if op == "struct"
    integer = ZeroTuple.new(0, b)
    float = ZeroTuple.new(x, b)
    peer = ZeroTuple.new(-x, b)
  else
    integer = ZeroPoint.new(0, b)
    float = ZeroPoint.new(x, b)
    peer = ZeroPoint.new(-x, b)
  end
  # Unequal keys may collide. Equal keys must hash and look up alike.
  keys = {integer => a, float => b}
  [integer == float, integer.eql?(float), float.eql?(peer), float.hash == peer.hash,
   keys.size, keys[integer], keys[float], keys[peer]]
end
