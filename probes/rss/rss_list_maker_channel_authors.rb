# targets: RSS::Maker::ChannelBase::AuthorsBase#<< RSS::Maker::ChannelBase::AuthorsBase#[] RSS::Maker::ChannelBase::AuthorsBase#[]= RSS::Maker::ChannelBase::AuthorsBase#clear RSS::Maker::ChannelBase::AuthorsBase#each RSS::Maker::ChannelBase::AuthorsBase#empty? RSS::Maker::ChannelBase::AuthorsBase#first RSS::Maker::ChannelBase::AuthorsBase#last RSS::Maker::ChannelBase::AuthorsBase#new_author RSS::Maker::ChannelBase::AuthorsBase#new_child RSS::Maker::ChannelBase::AuthorsBase#pop RSS::Maker::ChannelBase::AuthorsBase#push RSS::Maker::ChannelBase::AuthorsBase#replace RSS::Maker::ChannelBase::AuthorsBase#shift RSS::Maker::ChannelBase::AuthorsBase#size RSS::Maker::ChannelBase::AuthorsBase#to_feed RSS::Maker::ChannelBase::AuthorsBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::Authors.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_author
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
p [:transfer, RSS::Maker::ChannelBase::AuthorsBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
