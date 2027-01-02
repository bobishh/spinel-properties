# targets: Array#first Array#last Array#length Array#size Array#empty? Array#take Array#drop Array#values_at
[[], [false], [3, nil, 1]].each do |xs|
  p [:edges, xs.length, xs.size, xs.empty?, xs.first, xs.last, xs.values_at(0, -1, 3, -4)]
  [0, 1, 3, 4].each do |n|
    p [:split, n, xs.first(n), xs.last(n), xs.take(n), xs.drop(n)]
  end
end
begin
  p [:negative, [2, 4].take(-1)]
rescue ArgumentError => e
  p [:negative, e.class]
end
