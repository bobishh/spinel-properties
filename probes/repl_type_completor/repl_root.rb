# targets: ReplTypeCompletor::RootScope#[] ReplTypeCompletor::RootScope#get_const ReplTypeCompletor::RootScope#get_cvar ReplTypeCompletor::RootScope#global_variables ReplTypeCompletor::RootScope#level ReplTypeCompletor::RootScope#level_of ReplTypeCompletor::RootScope#local_variables ReplTypeCompletor::RootScope#module_nesting ReplTypeCompletor::RootScope#module_own_constant? ReplTypeCompletor::RootScope#mutable? ReplTypeCompletor::RootScope#self_object ReplTypeCompletor::RootScope#self_type ReplTypeCompletor::RootScope.type_by_name
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "repl_type_completor"
m = ReplTypeCompletor
class DemoRoot
  @@count = 1
  Color = :green
end
sample = 12
root = m::RootScope.new(binding, self, [:fresh])
p [root.level, root.level_of("sample", :lvar), root.mutable?, root.module_nesting.last.first]
p [root.self_object.equal?(self), root.self_type.inspect, root.local_variables.include?("fresh"), root.global_variables.include?("$0")]
p [root["sample"].inspect, root["fresh"].inspect, root["missing"].inspect]
p [root.module_own_constant?(DemoRoot, "Color"), root.get_const(DemoRoot, ["Color"]).inspect, root.get_cvar(DemoRoot, [], "@@count").inspect]
p %w[@a @@b $c X name %break].map { |v| m::RootScope.type_by_name(v) }
