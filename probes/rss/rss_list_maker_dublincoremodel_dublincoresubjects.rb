# targets: RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#<< RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#[] RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#[]= RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#clear RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#each RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#empty? RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#first RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#last RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#new_child RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#new_subject RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#pop RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#push RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#replace RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#shift RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#size RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::DublinCoreSubjects.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_subject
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
p [:transfer, RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
