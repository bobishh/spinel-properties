# targets: RSS::Maker::ChannelBase::SkipDaysBase#<< RSS::Maker::ChannelBase::SkipDaysBase#[] RSS::Maker::ChannelBase::SkipDaysBase#[]= RSS::Maker::ChannelBase::SkipDaysBase#clear RSS::Maker::ChannelBase::SkipDaysBase#each RSS::Maker::ChannelBase::SkipDaysBase#empty? RSS::Maker::ChannelBase::SkipDaysBase#first RSS::Maker::ChannelBase::SkipDaysBase#last RSS::Maker::ChannelBase::SkipDaysBase#new_child RSS::Maker::ChannelBase::SkipDaysBase#new_day RSS::Maker::ChannelBase::SkipDaysBase#pop RSS::Maker::ChannelBase::SkipDaysBase#push RSS::Maker::ChannelBase::SkipDaysBase#replace RSS::Maker::ChannelBase::SkipDaysBase#shift RSS::Maker::ChannelBase::SkipDaysBase#size RSS::Maker::ChannelBase::SkipDaysBase#to_feed RSS::Maker::ChannelBase::SkipDaysBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::SkipDays.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_day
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
p [:transfer, RSS::Maker::ChannelBase::SkipDaysBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
