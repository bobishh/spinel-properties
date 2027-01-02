# targets: Marshal.dump
x = ["a"]
p [:shared, Marshal.dump([x, x]).bytes, Marshal.dump([x, x.dup]).bytes]
begin
  Marshal.dump([[1]], 1)
rescue ArgumentError => e
  p [:depth, e.class]
end
