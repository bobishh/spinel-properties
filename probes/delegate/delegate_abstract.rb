# targets: Delegator#__setobj__
require "delegate"
base = Delegator.allocate
begin
  base.__setobj__(["value"])
rescue NotImplementedError => err
  p [:abstract,err.class,err.message]
end
concrete = SimpleDelegator.new(1)
concrete.__setobj__([1,2])
p [:reassigned,concrete.size,concrete.__getobj__]
