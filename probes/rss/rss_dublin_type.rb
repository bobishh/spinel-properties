# targets: RSS::DublinCoreModel::DublinCoreType#content RSS::DublinCoreModel::DublinCoreType#content= RSS::DublinCoreModel::DublinCoreType#full_name RSS::DublinCoreModel::DublinCoreType#maker_target RSS::DublinCoreModel::DublinCoreType#setup_maker_attributes RSS::DublinCoreModel::DublinCoreType#value RSS::DublinCoreModel::DublinCoreType#value= RSS::DublinCoreModel::DublinCoreType.required_prefix RSS::DublinCoreModel::DublinCoreType.required_uri RSS::Maker::DublinCoreModel::DublinCoreTypesBase::DublinCoreTypeBase#content RSS::Maker::DublinCoreModel::DublinCoreTypesBase::DublinCoreTypeBase#content= RSS::Maker::DublinCoreModel::DublinCoreTypesBase::DublinCoreTypeBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreTypesBase::DublinCoreTypeBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreTypesBase::DublinCoreTypeBase#value RSS::Maker::DublinCoreModel::DublinCoreTypesBase::DublinCoreTypeBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreType
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <type> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_types)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <type> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_type, feed.channel.dc_types.size]
