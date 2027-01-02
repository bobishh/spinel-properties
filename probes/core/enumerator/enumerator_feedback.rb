# targets: Enumerator#with_object
replies = []
source = Enumerator.new do |y|
  replies << y.yield(1, 2)
  replies << y.yield([3, 4])
  replies << y.yield
  :ended
end
memo = []
result = source.with_object(memo) do |entry, acc|
  acc << entry
  acc.length * 10
end
p [:reply, replies, result.equal?(memo), memo]

visited = []
cursor = Enumerator.new do |y|
  begin
    visited << :first
    y.yield(3, 5)
    visited << :second
    y.yield(7, 9)
    visited << :last
  ensure
    visited << :finished
  end
end
stopped = cursor.with_object(:seed) { |entry, acc| break [entry, acc] }
p [:break, stopped, visited]

partial = []
begin
  [1, 2, 3].each.with_object(partial) do |n, acc|
    raise ArgumentError, "stop" if n == 2
    acc << n
  end
  p [:failure, :unexpected, partial]
rescue ArgumentError => e
  p [:failure, e.class, e.message, partial]
end
