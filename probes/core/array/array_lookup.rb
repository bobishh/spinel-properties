# targets: Array#dig Array#fetch
rows = [{a: [nil, false]}, {}, nil, 4]
p [:nested, rows.dig(0, :a, -1), rows.dig(1, :a, 0), rows.dig(2, :a), rows.dig(9, 0)]
begin
  p [:scalar, rows.dig(3, 0)]
rescue TypeError => e
  p [:scalar, e.class]
end
xs = [false, nil, 7]
[-4, -3, -1, 0, 1, 2, 3].each do |i|
  p [:fallback, i, xs.fetch(i, :missing), xs.fetch(i) { |n| [:index, n] }]
end
begin
  p [:missing, xs.fetch(-4)]
rescue IndexError => e
  p [:missing, e.class]
end
