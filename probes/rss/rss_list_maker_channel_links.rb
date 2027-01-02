# targets: RSS::Maker::ChannelBase::LinksBase#<< RSS::Maker::ChannelBase::LinksBase#[] RSS::Maker::ChannelBase::LinksBase#[]= RSS::Maker::ChannelBase::LinksBase#clear RSS::Maker::ChannelBase::LinksBase#each RSS::Maker::ChannelBase::LinksBase#empty? RSS::Maker::ChannelBase::LinksBase#first RSS::Maker::ChannelBase::LinksBase#last RSS::Maker::ChannelBase::LinksBase#new_child RSS::Maker::ChannelBase::LinksBase#new_link RSS::Maker::ChannelBase::LinksBase#pop RSS::Maker::ChannelBase::LinksBase#push RSS::Maker::ChannelBase::LinksBase#replace RSS::Maker::ChannelBase::LinksBase#shift RSS::Maker::ChannelBase::LinksBase#size RSS::Maker::ChannelBase::LinksBase#to_feed RSS::Maker::ChannelBase::LinksBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::Links.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_link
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
p [:transfer, RSS::Maker::ChannelBase::LinksBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
