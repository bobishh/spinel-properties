# targets: RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#<< RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#[] RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#[]= RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#clear RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#each RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#empty? RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#first RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#last RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#new_child RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#new_coverage RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#pop RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#push RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#replace RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#shift RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#size RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreCoverages.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_coverage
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
