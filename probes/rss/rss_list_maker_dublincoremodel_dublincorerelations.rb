# targets: RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#<< RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#[] RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#[]= RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#clear RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#each RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#empty? RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#first RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#last RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#new_child RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#new_relation RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#pop RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#push RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#replace RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#shift RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#size RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreRelationsBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreRelations.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_relation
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreRelationsBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
