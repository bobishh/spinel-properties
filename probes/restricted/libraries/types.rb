# targets: Fiddle::BasicTypes.included Fiddle::Win32Types.included
require "fiddle/import"
require "fiddle/types"
module Names
  def self.typealias(name,type)
    (@map ||= {})[name]=type
  end
  def self.mapping
    @map
  end
end
Fiddle::BasicTypes.included(Names)
p Names.mapping.keys.sort
Fiddle::Win32Types.included(Names)
p Names.mapping.fetch("BOOL")
