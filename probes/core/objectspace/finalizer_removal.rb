# targets: ObjectSpace.define_finalizer ObjectSpace.undefine_finalizer
x=Object.new
callback=proc { |_| nil }
pair=ObjectSpace.define_finalizer(x,callback)
p [pair.last==callback,ObjectSpace.undefine_finalizer(x).equal?(x)]
begin
  ObjectSpace.define_finalizer(1,callback)
rescue ArgumentError, FrozenError => e
  p e.class
end
