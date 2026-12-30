h = {a: 1}
e = h.each
e.next
begin
  h[:b] = 2
  p h
rescue RuntimeError
  p :iterating
end
