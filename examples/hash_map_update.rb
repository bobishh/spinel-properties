h = {a: 1, b: 2}
e = h.map
p e.map { |pair| h[:b] = 9; pair }
