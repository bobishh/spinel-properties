# targets: Array#collect Array#collect! Array#filter Array#filter! Array#select Array#reject Array#sum
[[], [1], [3, 0, 3, -2]].each do |xs|
  p [:map, xs.collect { |n| -n }, xs.sum, xs.sum(5) { |n| n * n }]
  p [:select, xs.filter { |n| n > 0 }, xs.select { |n| n == 0 }, xs.reject { |n| n > 0 }]
  result = xs.filter! { |n| n > 0 }
  p [:filter, result.nil?, result.equal?(xs), xs]
end
partial = [1, 2, 3]
begin
  partial.collect! do |n|
    raise ArgumentError, "stop" if n == 2
    n + 10
  end
  p [:partial, :unexpected, partial]
rescue ArgumentError => e
  p [:partial, e.class, e.message, partial]
end
