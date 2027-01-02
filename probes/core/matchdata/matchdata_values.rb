# targets: MatchData#inspect MatchData#length MatchData#size MatchData#to_a MatchData#to_s
["", "x", "xy", "éx\0"].each do |s|
  m = /(?<first>x)(?<last>y)?/.match(s)
  if m
    p [:values, s, m.length, m.size, m.inspect, m.to_a, m.to_s]
    copy = m.to_a
    copy.clear
    p [:snapshot, m.to_a]
  else
    p [:miss, s, m]
  end
end
empty = /()()/.match("")
p [:empty, empty.inspect, empty.length, empty.size, empty.to_s, empty.to_a]
