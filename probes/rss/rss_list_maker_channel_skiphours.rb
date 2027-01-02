# targets: RSS::Maker::ChannelBase::SkipHoursBase#<< RSS::Maker::ChannelBase::SkipHoursBase#[] RSS::Maker::ChannelBase::SkipHoursBase#[]= RSS::Maker::ChannelBase::SkipHoursBase#clear RSS::Maker::ChannelBase::SkipHoursBase#each RSS::Maker::ChannelBase::SkipHoursBase#empty? RSS::Maker::ChannelBase::SkipHoursBase#first RSS::Maker::ChannelBase::SkipHoursBase#last RSS::Maker::ChannelBase::SkipHoursBase#new_child RSS::Maker::ChannelBase::SkipHoursBase#new_hour RSS::Maker::ChannelBase::SkipHoursBase#pop RSS::Maker::ChannelBase::SkipHoursBase#push RSS::Maker::ChannelBase::SkipHoursBase#replace RSS::Maker::ChannelBase::SkipHoursBase#shift RSS::Maker::ChannelBase::SkipHoursBase#size RSS::Maker::ChannelBase::SkipHoursBase#to_feed RSS::Maker::ChannelBase::SkipHoursBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::SkipHours.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_hour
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
p [:transfer, RSS::Maker::ChannelBase::SkipHoursBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
