# targets: String#intern String#to_sym Symbol#== Symbol#=== Symbol#empty? Symbol#inspect Symbol#intern Symbol#size Symbol#to_sym
["", "name", "a b", "a\0b", "é"].each do |s|
  sym = s.to_sym
  p [:text, s.bytes, sym.size, sym.empty?, sym.inspect]
  p [:identity, sym == s.intern, sym === s, sym === s.to_sym, sym.intern.equal?(sym), sym.to_sym.equal?(sym)]
end
begin
  p [:invalid, "\xFF".to_sym]
rescue EncodingError => e
  p [:invalid, e.class]
end
