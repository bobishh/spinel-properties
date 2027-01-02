# targets: RBS::Test.suffix= RBS::Test::CallTrace#method_name RBS::Test::Hook.alias_names RBS::Test::Hook.hook_instance_method RBS::Test::Hook.hook_method_source RBS::Test::Hook.hook_singleton_method RBS::Test::Hook.setup_alias_method_chain RBS::Test::Observer.register
require "rbs"
require "rbs/test"
class Pair
  def double(x)
    2*x
  end
  def self.kind
    :pair
  end
  def size
    2
  end
end
RBS::Test.suffix="sample"
h=RBS::Test::Hook
with,without=h.alias_names(:size,"a")
Pair.define_method(with){3}
h.setup_alias_method_chain(Pair,:size,random:"a")
p [Pair.new.size,Pair.new.public_send(without)]
p h.hook_method_source("Pair#",:double,"test",random:"a",params:[[:req,:x]]).last.include?("double")
log=[]
RBS::Test::Observer.register("demo") { |_,trace| log << trace.method_name }
h.hook_instance_method(Pair,:double,key:"demo")
h.hook_singleton_method(Pair,:kind,key:"demo")
p [Pair.new.double(4),Pair.kind,log]
