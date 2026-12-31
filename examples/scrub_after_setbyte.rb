s = +"a"
s.valid_encoding?
s.setbyte(0, 98)
begin
  p s.scrub(1)
rescue => e
  p e.class
end
