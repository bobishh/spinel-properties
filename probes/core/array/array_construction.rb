# targets: Array.[] Array.new Array.try_convert
a = Array[1, nil, 3]
p [:literal, a, Array[], Array.try_convert(a).equal?(a), Array.try_convert(3)]
shared = Array.new(2, [])
distinct = Array.new(2) { |i| [i] }
shared[0] << :tag
distinct[0] << :tag
p [:init, shared, distinct]
class BadArray
  def to_ary
    3
  end
end
begin
  p [:bad, Array.try_convert(BadArray.new)]
rescue TypeError => e
  p [:bad, e.class]
end
