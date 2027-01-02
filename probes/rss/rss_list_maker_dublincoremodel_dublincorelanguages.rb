# targets: RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#<< RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#[] RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#[]= RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#clear RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#each RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#empty? RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#first RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#last RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#new_child RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#new_language RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#pop RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#push RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#replace RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#shift RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#size RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreLanguages.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_language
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
