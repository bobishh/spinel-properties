# targets: Range#each Range#entries Range#hash Range#inspect Range#to_s
[(1..3), (1...3), (1...1), (2..1)].each do |r|
  items = []
  returned = r.each { |n| items << n }
  copy = Range.new(r.begin, r.end, r.exclude_end?)
  p [:range, r.inspect, r.to_s, r.hash == copy.hash, items, r.entries, returned == r]
end
begin
  p [:continuous, (1.0..2.0).entries]
rescue TypeError => e
  p [:continuous, e.class]
end
