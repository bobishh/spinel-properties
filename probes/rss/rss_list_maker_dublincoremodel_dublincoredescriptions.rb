# targets: RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#<< RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#[] RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#[]= RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#clear RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#each RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#empty? RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#first RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#last RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#new_child RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#new_description RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#pop RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#push RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#replace RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#shift RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#size RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreDescriptions.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_description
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
