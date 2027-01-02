# targets: ObjectSpace._dump_all ObjectSpace._dump_shapes
require "objspace.so"
begin
  ObjectSpace._dump_all(Object.new,false,nil,false)
rescue TypeError => e
  p e.class
end
p ObjectSpace._dump_shapes(+"",false)
