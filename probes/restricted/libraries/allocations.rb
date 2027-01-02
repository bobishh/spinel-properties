# targets: OpenStruct#p!
require "rubygems"
require "objspace/trace"
ObjectSpace.trace_object_allocations_stop
require "ostruct"
record = OpenStruct.new
result = record.p!("red", 3)
puts result.inspect
