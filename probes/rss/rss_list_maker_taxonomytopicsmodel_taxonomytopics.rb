# targets: RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#<< RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#[] RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#[]= RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#clear RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#each RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#empty? RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#first RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#last RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#new_child RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#pop RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#push RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#replace RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#resources RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#shift RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#size RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#to_feed RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::TaxonomyTopics.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
begin
  x.new_child
rescue NameError => e
  p [:missing_class, e.class, e.name]
end
a = "urn:a"
b = "urn:b"
x.push(a, b)
p [:resources, x.resources]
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
p [:transfer, RSS::Maker::TaxonomyTopicsModel::TaxonomyTopicsBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
