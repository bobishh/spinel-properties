# targets: Rake::EarlyTime#<=> Rake::EarlyTime#to_s Rake::FileCreationTask#needed? Rake::FileCreationTask#timestamp Rake::FileTask#needed? Rake::FileTask#timestamp Rake::FileTask.scope_name Rake::InvocationExceptionMixin#chain Rake::InvocationExceptionMixin#chain= Rake::LateTime#<=> Rake::LateTime#to_s Rake::Promise#recorder Rake::Promise#recorder= Rake::Promise#value Rake::Promise#work Rake::PseudoStatus#>> Rake::PseudoStatus#exited? Rake::PseudoStatus#exitstatus Rake::PseudoStatus#stopped? Rake::PseudoStatus#to_i Rake::RuleRecursionOverflowError#add_target Rake::RuleRecursionOverflowError#message
require "rake"
[0,1,12].each do |i|
 s=Rake::PseudoStatus.new(i)
 p [s.exitstatus,s.exited?,s.stopped?,s.to_i,s >> 8]
end
f=Rake::FileTask.new("owned",Rake.application)
a=Rake::FileCreationTask.new("owned",Rake.application)
p [f.needed?,f.timestamp.class,a.needed?,a.timestamp.class]
File.write("owned","abc")
p [f.needed?,f.timestamp.class,a.needed?,a.timestamp.class,Rake::FileTask.scope_name(Rake::Scope.empty,"x")]
[Rake::EARLY,Rake::LATE].each{|v|p [v.to_s,v <=> v,v <=> Time.at(0)]}
v=Rake::Promise.new([2]){|x|x*2}
v.recorder=nil
p v.recorder
v.work
p [v.value,v.value]
e=Rake::RuleRecursionOverflowError.new("loop")
e.add_target("a")
p e.message
r=RuntimeError.new.extend(Rake::InvocationExceptionMixin)
r.chain=Rake::InvocationChain::EMPTY
p r.chain.to_s
