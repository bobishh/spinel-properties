# targets: Fiddle::MemoryView#[] Fiddle::MemoryView#byte_size Fiddle::MemoryView#format Fiddle::MemoryView#item_size Fiddle::MemoryView#ndim Fiddle::MemoryView#obj Fiddle::MemoryView#readonly? Fiddle::MemoryView#release Fiddle::MemoryView#shape Fiddle::MemoryView#strides Fiddle::MemoryView#sub_offsets Fiddle::MemoryView#to_s Fiddle::MemoryView.export Fiddle::Pointer.[] Fiddle::Pointer.to_ptr Fiddle::Pointer#null? Fiddle::Pointer#size Fiddle::Pointer#to_s Fiddle::Pointer#to_str Fiddle::Pointer#[] Fiddle::Pointer#== Fiddle::Pointer#eql? Fiddle::Pointer#<=> Fiddle::Pointer#freed?
require "fiddle"
s=+"a\x00b".b
ptr=Fiddle::Pointer[s]
other=Fiddle::Pointer.to_ptr(s)
p [ptr.size,ptr.null?,ptr.freed?,ptr==other,ptr.eql?(other),ptr<=>other]
p [ptr[0],ptr[1],ptr[2],ptr.to_s,ptr.to_str]
Fiddle::MemoryView.export(ptr) do |v|
 p [v[0],v.byte_size,v.ndim,v.format,v.item_size,v.readonly?,v.obj.equal?(ptr)]
 p [v.shape,v.strides,v.sub_offsets,v.to_s]
end
v=Fiddle::MemoryView.new(ptr)
v.release
p v.obj
p s.bytes
