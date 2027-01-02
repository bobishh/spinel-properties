# targets: RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#<< RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#[] RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#[]= RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#clear RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#each RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#empty? RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#first RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#last RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#new_category RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#new_child RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#pop RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#push RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#replace RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#shift RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#size RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#to_feed RSS::Maker::ITunesChannelModel::ITunesCategoriesBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::ChannelBase::ITunesCategories.new(maker)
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
p [:transfer, RSS::Maker::ITunesChannelModel::ITunesCategoriesBase.instance_method(:to_feed).bind(x).call(nil, nil).size]
