a = [1, 2]
e = a.each_with_index
p e.map { |v, i| a[1] = 9; [v, i] }
