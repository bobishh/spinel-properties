a = [1, 2]
e = a.map
p(e.with_index(3) { |v, i| a[1] = 9 if i == 3; v })
