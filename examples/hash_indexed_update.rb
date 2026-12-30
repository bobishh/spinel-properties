h = {a: 1, b: 2}
p h.each_with_index.map { |pair, i| h[:b] = 9 if i == 0; pair }
