# targets: Kernel#p ObjectSpace._dump
require "objspace/trace"
ObjectSpace.trace_object_allocations_stop
p 1
p [ObjectSpace._dump(12,+"").strip,ObjectSpace._dump(nil,+"").strip]
