# targets: ObjectSpace.trace_object_allocations ObjectSpace.trace_object_allocations_clear ObjectSpace.trace_object_allocations_start ObjectSpace.trace_object_allocations_stop
require "objspace"
first=ObjectSpace.trace_object_allocations { String.new("local") }
p [:inside,ObjectSpace.allocation_sourcefile(first)==__FILE__]
ObjectSpace.trace_object_allocations_start
begin
  second=String.new("sample")
ensure
  ObjectSpace.trace_object_allocations_stop
end
p [:explicit,ObjectSpace.allocation_sourcefile(second)==__FILE__]
ObjectSpace.trace_object_allocations_clear
p [:cleared,ObjectSpace.allocation_sourcefile(first),ObjectSpace.allocation_sourcefile(second)]
