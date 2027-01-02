# targets: Tempfile::FinalizerManager#call Tempfile::FinalizerManager#register Tempfile::FinalizerManager#unlinked Tempfile::FinalizerManager#unlinked=
require "tempfile"
k=Tempfile::FinalizerManager.new("owned.tmp")
f=File.open("owned.tmp","w")
obj=Object.new
k.register(obj,f)
ObjectSpace.undefine_finalizer(obj)
p k.unlinked
k.unlinked=true
k.call(obj.object_id)
p [f.closed?,File.exist?("owned.tmp")]
