# targets: ObjectSpace.dump_all ObjectSpace.dump_shapes
require "objspace"
# Reject an unsupported destination before serialization can begin.
begin
  ObjectSpace.dump_all(output: :invalid)
rescue ArgumentError => e
  p [e.class, e.message]
end
begin
  ObjectSpace.dump_shapes(output: :invalid)
rescue ArgumentError => e
  p [e.class, e.message]
end
