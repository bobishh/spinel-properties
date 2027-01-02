# targets: RSS::Maker::DublinCoreModel::DublinCoreTypesBase#<< RSS::Maker::DublinCoreModel::DublinCoreTypesBase#[] RSS::Maker::DublinCoreModel::DublinCoreTypesBase#[]= RSS::Maker::DublinCoreModel::DublinCoreTypesBase#clear RSS::Maker::DublinCoreModel::DublinCoreTypesBase#each RSS::Maker::DublinCoreModel::DublinCoreTypesBase#empty? RSS::Maker::DublinCoreModel::DublinCoreTypesBase#first RSS::Maker::DublinCoreModel::DublinCoreTypesBase#last RSS::Maker::DublinCoreModel::DublinCoreTypesBase#new_child RSS::Maker::DublinCoreModel::DublinCoreTypesBase#new_type RSS::Maker::DublinCoreModel::DublinCoreTypesBase#pop RSS::Maker::DublinCoreModel::DublinCoreTypesBase#push RSS::Maker::DublinCoreModel::DublinCoreTypesBase#replace RSS::Maker::DublinCoreModel::DublinCoreTypesBase#shift RSS::Maker::DublinCoreModel::DublinCoreTypesBase#size RSS::Maker::DublinCoreModel::DublinCoreTypesBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreTypesBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreTypes.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_type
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreTypesBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
