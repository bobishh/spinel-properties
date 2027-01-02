# targets: RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#<< RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#[] RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#[]= RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#clear RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#each RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#empty? RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#first RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#last RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#new_child RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#new_contributor RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#pop RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#push RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#replace RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#shift RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#size RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreContributorsBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreContributors.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_contributor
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreContributorsBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
