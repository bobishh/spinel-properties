# targets: RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#<< RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#[] RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#[]= RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#clear RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#each RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#empty? RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#first RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#last RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#new_child RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#new_rights RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#pop RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#push RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#replace RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#shift RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#size RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreRightsListBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreRightsList.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_rights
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreRightsListBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
