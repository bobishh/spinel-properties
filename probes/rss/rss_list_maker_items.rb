# targets: RSS::Maker::ItemsBase#<< RSS::Maker::ItemsBase#[] RSS::Maker::ItemsBase#[]= RSS::Maker::ItemsBase#clear RSS::Maker::ItemsBase#do_sort RSS::Maker::ItemsBase#do_sort= RSS::Maker::ItemsBase#each RSS::Maker::ItemsBase#empty? RSS::Maker::ItemsBase#first RSS::Maker::ItemsBase#last RSS::Maker::ItemsBase#max_size RSS::Maker::ItemsBase#max_size= RSS::Maker::ItemsBase#new_child RSS::Maker::ItemsBase#new_item RSS::Maker::ItemsBase#normalize RSS::Maker::ItemsBase#pop RSS::Maker::ItemsBase#push RSS::Maker::ItemsBase#replace RSS::Maker::ItemsBase#shift RSS::Maker::ItemsBase#size RSS::Maker::ItemsBase#to_feed RSS::Maker::ItemsBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_item
p [:children, a.class, b.class, x.size, x.first.equal?(a), x.last.equal?(b)]
x[0] = b
x << a
x.unshift(a)
x.push(b)
seen = []
x.each { |item| seen << item.equal?(a) }
p [:order, seen, x[-1].equal?(b), x.pop.equal?(b), x.shift.equal?(a)]
x.replace([b, a])
p [:replace, x.size, x.first.equal?(b), x.last.equal?(a)]
x.do_sort = false
x.max_size = 1
p [:limit, x.do_sort, x.max_size, x.normalize.size, x.size]
x.clear
p [:cleared, x.empty?, x.size]
p [:transfer, RSS::Maker::ItemsBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
