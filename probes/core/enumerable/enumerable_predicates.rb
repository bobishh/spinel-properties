# targets: Enumerable#all? Enumerable#none? Enumerable#one? Enumerable#include? Enumerable#member?
[[], [false, nil], [false, 0], [0, 1, nil, 2]].each do |xs|
  source = xs.each
  p [:default, source.all?, source.none?, source.one?]
  p [:member, source.include?(nil), source.member?(0.0), source.member?(false)]
  calls = []
  hit = source.one? { |n| calls << n; n }
  p [:short, hit, calls]
  p [:pattern, source.none?(Integer), source.one?(Integer), source.all?(Integer)]
end
