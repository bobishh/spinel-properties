# targets: WeakRef#__getobj__ WeakRef#__setobj__ WeakRef#weakref_alive?
require "weakref"
[false,nil,true,+"owned"].each do |target|
  r=WeakRef.new(target)
  p [r.weakref_alive?,r.__getobj__.equal?(target),r.__setobj__(:other),r.__getobj__.equal?(target)]
end
