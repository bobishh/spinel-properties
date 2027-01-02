# targets: Hash.[] Hash.try_convert
source = Hash[:x, 3, :y, false, :x, 0]
p [:copy, source.to_a, Hash[source].equal?(source), Hash[source].to_a]
p [:pairs, Hash[[[:a], [:b, 3]]].to_a, Hash[].to_a]
p [:convert, Hash.try_convert(source).equal?(source), Hash.try_convert([[:a, 1]])]
begin
  p [:odd, Hash[:x, 3, :y].to_a]
rescue ArgumentError => e
  p [:odd, e.class]
end
