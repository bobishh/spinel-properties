# targets: Enumerable#collect_concat Enumerable#detect Enumerable#filter Enumerable#find_all Enumerable#reject Enumerable#uniq
values = [nil, 2, false, nil, 2, 1, 0].each
p [:nullable, values.uniq, values.detect { |x| !x.nil? }]
p [:filters, values.filter { |x| x }, values.find_all { |x| x.nil? }, values.reject { |x| x }]
xs = [4, 2, 3, 1].each
p [:keys, xs.uniq { |x| x % 2 }, xs.detect { |x| x > 4 }]
p [:concat, xs.collect_concat { |x| x.even? ? [x, [x]] : x }]
