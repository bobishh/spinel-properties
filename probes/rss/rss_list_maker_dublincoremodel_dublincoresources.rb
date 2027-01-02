# targets: RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#<< RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#[] RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#[]= RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#clear RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#each RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#empty? RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#first RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#last RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#new_child RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#new_source RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#pop RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#push RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#replace RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#shift RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#size RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreSourcesBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreSources.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_source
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreSourcesBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
