# targets: RSS::Maker::ChannelBase::CategoriesBase#<< RSS::Maker::ChannelBase::CategoriesBase#[] RSS::Maker::ChannelBase::CategoriesBase#[]= RSS::Maker::ChannelBase::CategoriesBase#clear RSS::Maker::ChannelBase::CategoriesBase#each RSS::Maker::ChannelBase::CategoriesBase#empty? RSS::Maker::ChannelBase::CategoriesBase#first RSS::Maker::ChannelBase::CategoriesBase#last RSS::Maker::ChannelBase::CategoriesBase#new_category RSS::Maker::ChannelBase::CategoriesBase#new_child RSS::Maker::ChannelBase::CategoriesBase#pop RSS::Maker::ChannelBase::CategoriesBase#push RSS::Maker::ChannelBase::CategoriesBase#replace RSS::Maker::ChannelBase::CategoriesBase#shift RSS::Maker::ChannelBase::CategoriesBase#size RSS::Maker::ChannelBase::CategoriesBase#to_feed RSS::Maker::ChannelBase::CategoriesBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::Categories.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_category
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
p [:transfer, RSS::Maker::ChannelBase::CategoriesBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
