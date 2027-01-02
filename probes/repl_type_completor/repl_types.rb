# targets: ReplTypeCompletor::Types::InstanceType#all_methods ReplTypeCompletor::Types::InstanceType#constants ReplTypeCompletor::Types::InstanceType#expand_params ReplTypeCompletor::Types::InstanceType#inspect ReplTypeCompletor::Types::InstanceType#inspect_without_params ReplTypeCompletor::Types::InstanceType#instances ReplTypeCompletor::Types::InstanceType#instances_private_methods ReplTypeCompletor::Types::InstanceType#klass ReplTypeCompletor::Types::InstanceType#methods ReplTypeCompletor::Types::InstanceType#nillable? ReplTypeCompletor::Types::InstanceType#nonnillable ReplTypeCompletor::Types::InstanceType#params ReplTypeCompletor::Types::InstanceType#raw_params ReplTypeCompletor::Types::InstanceType#rbs_methods ReplTypeCompletor::Types::InstanceType#singleton_methods ReplTypeCompletor::Types::InstanceType#transform ReplTypeCompletor::Types::InstanceType#types ReplTypeCompletor::Types::SingletonType#all_methods ReplTypeCompletor::Types::SingletonType#constants ReplTypeCompletor::Types::SingletonType#inspect ReplTypeCompletor::Types::SingletonType#methods ReplTypeCompletor::Types::SingletonType#module_or_class ReplTypeCompletor::Types::SingletonType#nillable? ReplTypeCompletor::Types::SingletonType#nonnillable ReplTypeCompletor::Types::SingletonType#transform ReplTypeCompletor::Types::SingletonType#types ReplTypeCompletor::Types::UnionType#all_methods ReplTypeCompletor::Types::UnionType#constants ReplTypeCompletor::Types::UnionType#inspect ReplTypeCompletor::Types::UnionType#methods ReplTypeCompletor::Types::UnionType#nillable? ReplTypeCompletor::Types::UnionType#nonnillable ReplTypeCompletor::Types::UnionType#transform ReplTypeCompletor::Types::UnionType#types ReplTypeCompletor::Types::UnionType.[]
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "repl_type_completor"
t = ReplTypeCompletor::Types
i = t::InstanceType.new(Array, nil, [[1, :x]])
s = t::SingletonType.new(Math)
u = t::UnionType[i, s, t::NIL]
p [s.module_or_class, i.klass, i.raw_params, i.instances, i.instances_private_methods.empty?, i.singleton_methods.empty?, i.rbs_methods.empty?]
p [i.params[:Elem].inspect, i.expand_params[:Elem].inspect, i.inspect_without_params]
[i, s, u].each do |v|
  p [v.inspect, v.types.size, v.nillable?, v.nonnillable.inspect]
  p [v.methods.include?(:length), v.all_methods.include?(:puts), v.constants.include?(:PI)]
  p v.transform { |x| x }.inspect
end
