# targets: RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#<< RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#[] RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#[]= RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#clear RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#each RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#empty? RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#first RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#last RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#new_child RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#new_format RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#pop RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#push RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#replace RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#shift RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#size RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreFormatsBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreFormats.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_format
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreFormatsBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
