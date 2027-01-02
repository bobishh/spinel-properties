# targets: Enumerable#zip
data = [1, 2, 3].each
p [:arrays, data.zip([false], [1, 2, 3, 4])]
p [:streams, data.zip((5..7), [1, nil].each)]
seen = []
result = data.zip([false]) { |row| seen << row }
p [:block, result, seen]
begin
  p [:invalid, data.zip(2)]
rescue TypeError => e
  p [:invalid, e.class]
end
