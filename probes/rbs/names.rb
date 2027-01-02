# targets: Kernel#Namespace Kernel#TypeName
require "rbs"
["Foo","::A::B"].each do |s|
 p [Namespace(s).to_s,TypeName(s).to_s]
end
