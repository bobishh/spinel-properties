# targets: RSS::Maker::DublinCoreModel::DublinCoreDatesBase#<< RSS::Maker::DublinCoreModel::DublinCoreDatesBase#[] RSS::Maker::DublinCoreModel::DublinCoreDatesBase#[]= RSS::Maker::DublinCoreModel::DublinCoreDatesBase#clear RSS::Maker::DublinCoreModel::DublinCoreDatesBase#each RSS::Maker::DublinCoreModel::DublinCoreDatesBase#empty? RSS::Maker::DublinCoreModel::DublinCoreDatesBase#first RSS::Maker::DublinCoreModel::DublinCoreDatesBase#last RSS::Maker::DublinCoreModel::DublinCoreDatesBase#new_child RSS::Maker::DublinCoreModel::DublinCoreDatesBase#new_date RSS::Maker::DublinCoreModel::DublinCoreDatesBase#pop RSS::Maker::DublinCoreModel::DublinCoreDatesBase#push RSS::Maker::DublinCoreModel::DublinCoreDatesBase#replace RSS::Maker::DublinCoreModel::DublinCoreDatesBase#shift RSS::Maker::DublinCoreModel::DublinCoreDatesBase#size RSS::Maker::DublinCoreModel::DublinCoreDatesBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreDatesBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreDates.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_date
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
x.clear
p [:cleared, x.empty?, x.size]
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreDatesBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
