h = {a: 1, b: 2}
e = h.each
e.next
h.delete(:b)
begin
  p e.next
rescue StopIteration
  p :done
end
