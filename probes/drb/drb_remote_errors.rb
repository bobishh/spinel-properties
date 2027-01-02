# targets: DRb::DRbRemoteError#reason DRb::DRbUnknownError#unknown DRb::DRbUnknownError._load DRb::DRbUnknownError#_dump
require "drb/drb"
err = DRb::DRbRemoteError.new(ArgumentError.new("missing"))
p [err.reason, err.message]
payload = Marshal.dump([:letter, 3])
obj = DRb::DRbUnknown.new("uninitialized constant ImaginaryExample", payload)
wrapper = DRb::DRbUnknownError.new(obj)
p [wrapper.unknown.equal?(obj), wrapper.message, wrapper._dump(-1) == Marshal.dump(obj)]
p DRb::DRbUnknownError._load(payload)
