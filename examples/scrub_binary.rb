s = ["80"].pack("H*").force_encoding("UTF-8")
s.force_encoding("ASCII-8BIT")
begin
  p s.scrub("\x80").bytes
rescue ArgumentError
  p :invalid
end
