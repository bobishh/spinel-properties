# targets: Set#classify Set#collect! Set#delete_if Set#divide Set#each Set#filter!
[Set.new, Set[1, 2, 3, 4, 4]].each do |s|
  seen = []
  s.each { |x| seen << x }
  p [:visit, seen, s.classify { |x| x.odd? }, s.divide { |x| x % 2 }.map(&:to_a).sort]
  p [:collapse, s.collect! { |x| x % 3 }.equal?(s), s.to_a]
  p [:delete, s.delete_if { |x| x.even? }.equal?(s), s.to_a]
  p [:filter, s.filter! { |x| x.odd? }, s.filter! { false }, s.empty?]
end
