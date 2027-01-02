# targets: ObjectSpace.count_iseq ObjectSpace.dump ObjectSpace.each_iseq ObjectSpace::InternalObjectWrapper#inspect ObjectSpace::InternalObjectWrapper#internal_object_id ObjectSpace::InternalObjectWrapper#type
require "objspace"
require "debug/session"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)
sample = +"fixture"
dump = ObjectSpace.dump(sample)
p [dump.include?("STRING"), dump.include?("fixture")]
def sample_method
  7
end
sequence = RubyVM::InstructionSequence.of(method(:sample_method))
seen = false
ObjectSpace.each_iseq { |iseq| seen = true if iseq.equal?(sequence) }
p [seen, ObjectSpace.count_iseq.class]
record = ObjectSpace.reachable_objects_from(sequence).find { |o| ObjectSpace::InternalObjectWrapper === o }
if record
  p [record.type, record.internal_object_id.is_a?(Integer), record.inspect.class]
end
