# targets: Gem::Deprecate.rubygems_deprecate Gem::Deprecate.rubygems_deprecate_command
require "rubygems/deprecate"
module Gem::Deprecate
 def local_legacy(x) = x+1
end
Gem::Deprecate.rubygems_deprecate(:local_legacy)
Gem::Deprecate.rubygems_deprecate_command
obj=Object.new.extend(Gem::Deprecate)
Gem::Deprecate.skip_during {p [obj.local_legacy(2),obj.deprecated?]}
