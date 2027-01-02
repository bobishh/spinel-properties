# targets: RSS::DublinCoreModel::DublinCoreTitle#content RSS::DublinCoreModel::DublinCoreTitle#content= RSS::DublinCoreModel::DublinCoreTitle#full_name RSS::DublinCoreModel::DublinCoreTitle#maker_target RSS::DublinCoreModel::DublinCoreTitle#setup_maker_attributes RSS::DublinCoreModel::DublinCoreTitle#value RSS::DublinCoreModel::DublinCoreTitle#value= RSS::DublinCoreModel::DublinCoreTitle.required_prefix RSS::DublinCoreModel::DublinCoreTitle.required_uri RSS::Maker::DublinCoreModel::DublinCoreTitlesBase::DublinCoreTitleBase#content RSS::Maker::DublinCoreModel::DublinCoreTitlesBase::DublinCoreTitleBase#content= RSS::Maker::DublinCoreModel::DublinCoreTitlesBase::DublinCoreTitleBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreTitlesBase::DublinCoreTitleBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreTitlesBase::DublinCoreTitleBase#value RSS::Maker::DublinCoreModel::DublinCoreTitlesBase::DublinCoreTitleBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreTitle
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <title> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_titles)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <title> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_title, feed.channel.dc_titles.size]
