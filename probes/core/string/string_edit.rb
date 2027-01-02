# targets: String#prepend String#append_as_bytes
s = +"ab"
p [:prepend, s.prepend("é", "\0", s).equal?(s), s.bytes]
t = +"é"
p [:append, t.append_as_bytes(0, -1, 256, "é".b).equal?(t), t.bytes, t.encoding.name, t.valid_encoding?]
u = +"abc"
p [:self_append, u.append_as_bytes(u, u).bytes]
begin
  p [:bad_prepend, s.prepend("x", nil)]
rescue TypeError => e
  p [:bad_prepend, e.class, s.bytes]
end
begin
  p [:bad_append, t.append_as_bytes(65, nil)]
rescue TypeError => e
  p [:bad_append, e.class, t.bytes]
end
begin
  p [:frozen, "abc".append_as_bytes(1)]
rescue FrozenError => e
  p [:frozen, e.class]
end
