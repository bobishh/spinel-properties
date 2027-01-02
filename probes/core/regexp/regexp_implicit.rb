# targets: Regexp#~
["", "éa", "aa", "a\0a"].each do |input|
  $_ = input
  p [:implicit, input, ~/(a)/, $&, $1]
end
$_ = nil
p [:missing, ~/a/, $&]
