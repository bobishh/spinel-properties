# targets: Continuation#[] Continuation#call Kernel.callcc
require "continuation"
p Kernel.callcc { |continuation| continuation.call(:value) }
p Kernel.callcc { |continuation| continuation[1,2] }
