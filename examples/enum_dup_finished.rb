e = [1].each
e.next
begin
  e.next
rescue StopIteration
end
begin
  p e.dup.next
rescue StopIteration
  p :done
end
