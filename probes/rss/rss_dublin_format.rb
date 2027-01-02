# targets: RSS::DublinCoreModel::DublinCoreFormat#content RSS::DublinCoreModel::DublinCoreFormat#content= RSS::DublinCoreModel::DublinCoreFormat#full_name RSS::DublinCoreModel::DublinCoreFormat#maker_target RSS::DublinCoreModel::DublinCoreFormat#setup_maker_attributes RSS::DublinCoreModel::DublinCoreFormat#value RSS::DublinCoreModel::DublinCoreFormat#value= RSS::DublinCoreModel::DublinCoreFormat.required_prefix RSS::DublinCoreModel::DublinCoreFormat.required_uri RSS::Maker::DublinCoreModel::DublinCoreFormatsBase::DublinCoreFormatBase#content RSS::Maker::DublinCoreModel::DublinCoreFormatsBase::DublinCoreFormatBase#content= RSS::Maker::DublinCoreModel::DublinCoreFormatsBase::DublinCoreFormatBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreFormatsBase::DublinCoreFormatBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreFormatsBase::DublinCoreFormatBase#value RSS::Maker::DublinCoreModel::DublinCoreFormatsBase::DublinCoreFormatBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreFormat
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <format> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_formats)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <format> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_format, feed.channel.dc_formats.size]
