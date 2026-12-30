e = [1].each
e.next
begin
  p e.dup.class
rescue TypeError
  p :active
end
