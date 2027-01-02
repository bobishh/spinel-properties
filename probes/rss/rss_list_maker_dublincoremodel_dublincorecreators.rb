# targets: RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#<< RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#[] RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#[]= RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#clear RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#each RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#empty? RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#first RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#last RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#new_child RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#new_creator RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#pop RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#push RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#replace RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#shift RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#size RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreCreators.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_creator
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreCreatorsBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
