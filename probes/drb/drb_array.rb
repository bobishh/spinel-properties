# targets: DRb::DRbArray#_dump DRb::DRbArray._load DRb::DRbUndumped#_dump DRb::DRbUnknown#_dump DRb::DRbUnknown#buf DRb::DRbUnknown#exception DRb::DRbUnknown#name DRb::DRbUnknown#reload DRb::DRbUnknown._load
require "drb"
x = DRb::DRbArray.new([1, "x", nil])
bytes = x._dump(2)
p [:array, DRb::DRbArray._load(bytes)]
u = DRb::DRbUnknown.new("uninitialized constant LocalItem", bytes)
p [:unknown, u.name, u.buf == bytes, u.exception.class, u._dump(2) == bytes]
p [:recover, u.reload, DRb::DRbUnknown._load(bytes)]
obj = Object.new.extend(DRb::DRbUndumped)
begin
  obj._dump(1)
rescue TypeError => e
  p [:refuse, e.class]
end
