# targets: OpenStruct#marshal_dump OpenStruct#marshal_dump! OpenStruct#encode_with OpenStruct#encode_with! OpenStruct#init_with OpenStruct#init_with!
require "ostruct"
class SyntheticCoder
  attr_reader :map
  def initialize
    @map = {}
  end
  def []=(k, v)
    @map[k] = v
  end
end
x = OpenStruct.new(value: nil, active: false)
a = SyntheticCoder.new
b = SyntheticCoder.new
x.encode_with(a)
x.encode_with!(b)
p [:encoded, a.map, b.map, x.marshal_dump, x.marshal_dump!]
y = OpenStruct.new
z = OpenStruct.new
y.init_with(a)
z.init_with!(b)
p [:decoded, y == x, z == x, y.active]
