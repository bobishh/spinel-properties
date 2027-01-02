# targets: Marshal.load Marshal.restore
items = ["a", nil, 2]
bytes = Marshal.dump([items, items, []])
a = Marshal.load(bytes)
b = Marshal.restore(bytes)
p [:round, a, b, a == b, a.equal?(b)]
p [:alias, a[0].equal?(a[1]), b[0].equal?(b[1])]
a[0] << false
p [:after, a[1], b[1]]
