# targets: Fiddle::Function#abi Fiddle::Function#name Fiddle::Function#need_gvl? Fiddle::Function#to_proc Fiddle::Handle#[] Fiddle::Handle#close Fiddle::Handle#close_enabled? Fiddle::Handle#disable_close Fiddle::Handle#enable_close Fiddle::Handle#sym Fiddle::Handle#sym_defined? Fiddle.dlopen
require "fiddle"
# Allocation alone leaves the library handle closed. No pointer access,
# foreign symbol lookup, closure creation or foreign function invocation.
handle = Fiddle::Handle.allocate
p [handle.close_enabled?, handle.enable_close, handle.close_enabled?,
   handle.disable_close, handle.close_enabled?]
def closed(label)
  yield
rescue Fiddle::DLError => e
  p [label, e.class, e.message]
end
closed(:lookup) { handle["absent_fixture"] }
closed(:symbol) { handle.sym("absent_fixture") }
closed(:defined) { handle.sym_defined?("absent_fixture") }
closed(:close) { handle.close }
metadata = Fiddle::Function.allocate.freeze
p [metadata.name, metadata.abi, metadata.need_gvl?, metadata.to_proc.lambda?]
begin
  Fiddle.dlopen(:invalid_library)
rescue TypeError => e
  p e.class
end
