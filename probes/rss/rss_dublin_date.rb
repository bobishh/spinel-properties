# targets: RSS::DublinCoreModel::DublinCoreDate#content RSS::DublinCoreModel::DublinCoreDate#content= RSS::DublinCoreModel::DublinCoreDate#full_name RSS::DublinCoreModel::DublinCoreDate#maker_target RSS::DublinCoreModel::DublinCoreDate#setup_maker_attributes RSS::DublinCoreModel::DublinCoreDate#value RSS::DublinCoreModel::DublinCoreDate#value= RSS::DublinCoreModel::DublinCoreDate.required_prefix RSS::DublinCoreModel::DublinCoreDate.required_uri RSS::Maker::DublinCoreModel::DublinCoreDatesBase::DublinCoreDateBase#content RSS::Maker::DublinCoreModel::DublinCoreDatesBase::DublinCoreDateBase#content= RSS::Maker::DublinCoreModel::DublinCoreDatesBase::DublinCoreDateBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreDatesBase::DublinCoreDateBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreDatesBase::DublinCoreDateBase#value RSS::Maker::DublinCoreModel::DublinCoreDatesBase::DublinCoreDateBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreDate
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = Time.utc(2024, 2, 29)
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = Time.utc(2024, 3, 1)
p [:content, x.value]
y = x.maker_target(maker.channel.dc_dates)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = Time.utc(2024, 2, 29)
p [:changed, y.content, x.content]
y.content = Time.utc(2024, 3, 1)
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_date, feed.channel.dc_dates.size]
