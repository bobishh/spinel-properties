# targets: RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#<< RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#[] RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#[]= RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#clear RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#each RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#empty? RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#first RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#have_required_values? RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#last RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#new_category RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#new_child RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#pop RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#push RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#replace RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#shift RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#size RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#text RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#text= RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#to_feed RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#to_feed_for_categories RSS::Maker::ITunesChannelModel::ITunesCategoriesBase::ITunesCategoryBase#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::ChannelBase::ITunesCategories::ITunesCategory.new(maker)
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
p [:required, x.text, x.have_required_values?]
x.text = "Arts"
p [:set, x.text, x.have_required_values?]
x.clear
p [:cleared, x.empty?, x.size]
p [:nested, x.to_feed_for_categories(nil, nil).size]
channel = RSS::Rss::Channel.new
x.to_feed(nil, channel)
p [:published, channel.itunes_categories.first.text]
