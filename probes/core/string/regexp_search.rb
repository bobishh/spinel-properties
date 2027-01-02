# targets: String#=~ String#match?
["", "éa", "aa", "a\0a"].each do |s|
  p [:match, s, s =~ /(a)/, $1]
  p [:predicate, s.match?(/a/, -1), s.match?(/a/, 1), s.match?(/a/, 99), $1]
end
begin
  p [:invalid, "aa" =~ "a"]
rescue TypeError => e
  p [:invalid, e.class]
end
