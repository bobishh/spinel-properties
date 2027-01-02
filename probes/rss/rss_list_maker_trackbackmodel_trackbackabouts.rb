# targets: RSS::Maker::TrackBackModel::TrackBackAboutsBase#<< RSS::Maker::TrackBackModel::TrackBackAboutsBase#[] RSS::Maker::TrackBackModel::TrackBackAboutsBase#[]= RSS::Maker::TrackBackModel::TrackBackAboutsBase#clear RSS::Maker::TrackBackModel::TrackBackAboutsBase#each RSS::Maker::TrackBackModel::TrackBackAboutsBase#empty? RSS::Maker::TrackBackModel::TrackBackAboutsBase#first RSS::Maker::TrackBackModel::TrackBackAboutsBase#last RSS::Maker::TrackBackModel::TrackBackAboutsBase#new_about RSS::Maker::TrackBackModel::TrackBackAboutsBase#new_child RSS::Maker::TrackBackModel::TrackBackAboutsBase#pop RSS::Maker::TrackBackModel::TrackBackAboutsBase#push RSS::Maker::TrackBackModel::TrackBackAboutsBase#replace RSS::Maker::TrackBackModel::TrackBackAboutsBase#shift RSS::Maker::TrackBackModel::TrackBackAboutsBase#size RSS::Maker::TrackBackModel::TrackBackAboutsBase#to_feed RSS::Maker::TrackBackModel::TrackBackAboutsBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items::Item::TrackBackAbouts.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_about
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
p [:transfer, RSS::Maker::TrackBackModel::TrackBackAboutsBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
