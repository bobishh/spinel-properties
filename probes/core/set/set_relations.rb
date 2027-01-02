# targets: Set#+ Set#< Set#<= Set#=== Set#> Set#>= Set#difference Set#eql? Set#hash Set#intersect? Set#intersection Set#proper_superset? Set#superset? Set#union
s = Set[1, 2]
[Set.new, Set[1], Set[2, 1], Set[2, 3], Set[1, 2, 3]].each do |t|
  p [:sizes, s < t, s <= t, s > t, s >= t, s.superset?(t), s.proper_superset?(t)]
  p [:same, s.eql?(t), s.hash == t.hash, s.intersect?(t), s === t]
  p [:algebra, (s + t).to_a, s.union(t).to_a, s.difference(t).to_a, s.intersection(t).to_a]
end
