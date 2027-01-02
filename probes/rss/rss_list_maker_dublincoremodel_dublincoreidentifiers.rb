# targets: RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#<< RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#[] RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#[]= RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#clear RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#each RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#empty? RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#first RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#last RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#new_child RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#new_identifier RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#pop RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#push RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#replace RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#shift RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#size RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreIdentifiers.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_identifier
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
