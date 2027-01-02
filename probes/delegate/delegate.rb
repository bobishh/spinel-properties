# targets: SimpleDelegator#__getobj__ SimpleDelegator#__setobj__ Delegator#! Delegator#!= Delegator#== Delegator#__getobj__ Delegator#__setobj__ Delegator#eql? Delegator#freeze Delegator#marshal_dump Delegator#method_missing Delegator#methods Delegator#protected_methods Delegator#public_methods Delegator.const_missing Delegator.delegating_block Delegator.public_api Delegator#marshal_load
require "delegate"
d=SimpleDelegator.new(+"one")
p [!d,d=="one",d!="two",d.eql?("one"),d.__getobj__,d.upcase]
d.__setobj__([1,2])
p [d.methods.include?(:size),d.public_methods.include?(:size),d.protected_methods.class]
p [Delegator.public_api.include?(:freeze),Delegator.delegating_block(:size).class]
arg=d.marshal_dump
s=SimpleDelegator.new(nil)
s.marshal_load(arg)
p [s.__getobj__,d.freeze.frozen?]
begin
  Delegator.new(1)
rescue NotImplementedError => e
  p e.class
end
begin
  Delegator.allocate.__getobj__
rescue NotImplementedError => e
  p e.class
end
begin
  Delegator.const_missing(:UnassignedExample)
rescue NameError => e
  p e.class
end
