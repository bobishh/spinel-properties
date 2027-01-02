# targets: IO::Buffer.for IO::Buffer.string IO::Buffer#get_string IO::Buffer#set_string IO::Buffer#slice IO::Buffer#clear IO::Buffer#copy
s = IO::Buffer.for("abcd".freeze)
b = IO::Buffer.new(6)
b.clear(33)
p [:copy, b.copy(s, 1, 3, 1), b.get_string]
view = b.slice(2, 2)
p [:write, view.set_string("AB"), b.get_string, b.get_string(6, 0)]
b.clear(90, 2, 1)
p [:view, view.get_string]
p [:owned, IO::Buffer.string(3) { |x| x.set_string("abc") }]
begin
  s.set_string("!")
rescue IO::Buffer::AccessError => e
  p [:frozen, e.class, s.get_string]
end
