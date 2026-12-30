e = [1].each
e.peek
begin
  p e.clone.class
rescue TypeError
  p :active
end
