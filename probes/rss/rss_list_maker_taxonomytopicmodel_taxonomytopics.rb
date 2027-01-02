# targets: RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#<< RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#[] RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#[]= RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#clear RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#each RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#empty? RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#first RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#last RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#new_child RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#new_taxo_topic RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#new_topic RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#pop RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#push RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#replace RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#shift RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#size RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#to_feed RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::TaxonomyTopics.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_taxo_topic
p [:alias, x.new_topic.class, x.pop.class]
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
p [:transfer, RSS::Maker::TaxonomyTopicModel::TaxonomyTopicsBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
