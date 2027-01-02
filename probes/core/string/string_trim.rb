# targets: String#lstrip! String#rstrip! String#strip!
["", "abc", " \t\n", "\0 hi \0", " \té\0 \r", "\u00A0x\u00A0"].each do |s|
  left = s.dup
  right = s.dup
  both = s.dup
  p [:left, s.bytes, left.lstrip!.equal?(left), left.bytes, left.lstrip!]
  p [:right, s.bytes, right.rstrip!.equal?(right), right.bytes, right.rstrip!]
  p [:both, s.bytes, both.strip!.equal?(both), both.bytes, both.strip!]
end
begin
  p [:frozen, "ok".strip!]
rescue FrozenError => e
  p [:frozen, e.class]
end
