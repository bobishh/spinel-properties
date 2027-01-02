# targets: Fiddle::CStructEntity#+ Fiddle::CStructEntity#- Fiddle::CStructEntity#[] Fiddle::CStructEntity#[]= Fiddle::CStructEntity#assign_names Fiddle::CStructEntity#set_ctypes Fiddle::CStructEntity#to_s Fiddle::CStructEntity.malloc Fiddle::CUnionEntity#set_ctypes
require "fiddle/import"
types=[Fiddle::TYPE_CHAR,Fiddle::TYPE_CHAR]
Fiddle::CStructEntity.malloc(types,Fiddle::RUBY_FREE) do |entry|
  entry.set_ctypes(types)
  entry.assign_names(["x","y"])
  entry["x"]=65
  entry["y"]=66
  p [entry["x"],entry["y"],entry.to_s,(entry+1).to_s(1),(entry-0).to_s(2)]
  entry["y"]=0
  p [entry["y"],entry.to_s.bytes]
end
Fiddle::CUnionEntity.malloc(types,Fiddle::RUBY_FREE) do |union|
  union.set_ctypes(types)
  union.assign_names(["x","y"])
  union["x"]=42
  p union["y"]
end
