# targets: Struct.new Struct#filter Struct#inspect Struct#select Struct#to_s Data.define Data#inspect Data#to_s
Pair = Struct.new(:a, :b)
Entry = Data.define(:a, :b)
x = Pair.new(1)
y = Entry.new(a: 1, b: nil)
p [:record, x.filter { |v| !v.nil? }, x.select { |v| v.nil? }, x.inspect, x.to_s]
p [:data, y.inspect, y.to_s]
begin
  Entry.new(a: 1)
rescue ArgumentError => e
  p [:missing, e.class]
end
