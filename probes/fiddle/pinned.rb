# targets: Fiddle::Pinned#clear Fiddle::Pinned#cleared? Fiddle::Pinned#ref Fiddle.last_error Fiddle.last_error=
require "fiddle"
x=+"item"
pinned=Fiddle::Pinned.new(x)
p [pinned.ref.equal?(x),pinned.cleared?]
pinned.clear
p pinned.cleared?
Fiddle.last_error=3
p Fiddle.last_error
