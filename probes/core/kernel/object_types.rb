# targets: Kernel#class Kernel#inspect Kernel#instance_of? Kernel#is_a? Kernel#kind_of? Kernel#nil? Kernel#to_s
class FieldHolder
  attr_writer :data
end
x = FieldHolder.new
y = x.clone
y.data = nil
z = y.clone
z.data = 9
[x, y, z].each do |item|
  p [:type, item.class, item.instance_of?(Object), item.is_a?(Object), item.kind_of?(FieldHolder), item.nil?]
  p [:fields, item.inspect.include?("@data="), item.inspect.include?("@data=nil"), item.inspect.include?("@data=9"), item.to_s.include?("@data")]
end
begin
  x.kind_of?(false)
rescue TypeError => e
  p [:bad_type, e.class]
end
