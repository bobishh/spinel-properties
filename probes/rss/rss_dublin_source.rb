# targets: RSS::DublinCoreModel::DublinCoreSource#content RSS::DublinCoreModel::DublinCoreSource#content= RSS::DublinCoreModel::DublinCoreSource#full_name RSS::DublinCoreModel::DublinCoreSource#maker_target RSS::DublinCoreModel::DublinCoreSource#setup_maker_attributes RSS::DublinCoreModel::DublinCoreSource#value RSS::DublinCoreModel::DublinCoreSource#value= RSS::DublinCoreModel::DublinCoreSource.required_prefix RSS::DublinCoreModel::DublinCoreSource.required_uri RSS::Maker::DublinCoreModel::DublinCoreSourcesBase::DublinCoreSourceBase#content RSS::Maker::DublinCoreModel::DublinCoreSourcesBase::DublinCoreSourceBase#content= RSS::Maker::DublinCoreModel::DublinCoreSourcesBase::DublinCoreSourceBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreSourcesBase::DublinCoreSourceBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreSourcesBase::DublinCoreSourceBase#value RSS::Maker::DublinCoreModel::DublinCoreSourcesBase::DublinCoreSourceBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreSource
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <source> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_sources)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <source> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_source, feed.channel.dc_sources.size]
