# targets: Enumerable#to_set
xs = [1, 1, 2, 3, 5].each
p [:elements, xs.to_set.to_a.sort, xs.to_set { |n| n % 3 }.to_a.sort]
p [:empty, [].each.to_set.empty?]
p [:numeric, [1, 1.0].each.to_set.size]
