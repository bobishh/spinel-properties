h = {a: 1, b: 2}
e = h.map
begin
  p e.map { |pair| h[:c] = 9; pair }
rescue => ex
  p ex.class
end
p h
