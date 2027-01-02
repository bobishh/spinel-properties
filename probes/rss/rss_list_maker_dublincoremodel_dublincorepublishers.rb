# targets: RSS::Maker::DublinCoreModel::DublinCorePublishersBase#<< RSS::Maker::DublinCoreModel::DublinCorePublishersBase#[] RSS::Maker::DublinCoreModel::DublinCorePublishersBase#[]= RSS::Maker::DublinCoreModel::DublinCorePublishersBase#clear RSS::Maker::DublinCoreModel::DublinCorePublishersBase#each RSS::Maker::DublinCoreModel::DublinCorePublishersBase#empty? RSS::Maker::DublinCoreModel::DublinCorePublishersBase#first RSS::Maker::DublinCoreModel::DublinCorePublishersBase#last RSS::Maker::DublinCoreModel::DublinCorePublishersBase#new_child RSS::Maker::DublinCoreModel::DublinCorePublishersBase#new_publisher RSS::Maker::DublinCoreModel::DublinCorePublishersBase#pop RSS::Maker::DublinCoreModel::DublinCorePublishersBase#push RSS::Maker::DublinCoreModel::DublinCorePublishersBase#replace RSS::Maker::DublinCoreModel::DublinCorePublishersBase#shift RSS::Maker::DublinCoreModel::DublinCorePublishersBase#size RSS::Maker::DublinCoreModel::DublinCorePublishersBase#to_feed RSS::Maker::DublinCoreModel::DublinCorePublishersBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCorePublishers.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_publisher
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCorePublishersBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
