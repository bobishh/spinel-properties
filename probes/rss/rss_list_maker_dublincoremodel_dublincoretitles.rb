# targets: RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#<< RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#[] RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#[]= RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#clear RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#each RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#empty? RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#first RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#last RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#new_child RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#new_title RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#pop RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#push RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#replace RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#shift RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#size RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreTitlesBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreTitles.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_title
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreTitlesBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
