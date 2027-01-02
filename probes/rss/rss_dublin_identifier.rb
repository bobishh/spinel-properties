# targets: RSS::DublinCoreModel::DublinCoreIdentifier#content RSS::DublinCoreModel::DublinCoreIdentifier#content= RSS::DublinCoreModel::DublinCoreIdentifier#full_name RSS::DublinCoreModel::DublinCoreIdentifier#maker_target RSS::DublinCoreModel::DublinCoreIdentifier#setup_maker_attributes RSS::DublinCoreModel::DublinCoreIdentifier#value RSS::DublinCoreModel::DublinCoreIdentifier#value= RSS::DublinCoreModel::DublinCoreIdentifier.required_prefix RSS::DublinCoreModel::DublinCoreIdentifier.required_uri RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase::DublinCoreIdentifierBase#content RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase::DublinCoreIdentifierBase#content= RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase::DublinCoreIdentifierBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase::DublinCoreIdentifierBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase::DublinCoreIdentifierBase#value RSS::Maker::DublinCoreModel::DublinCoreIdentifiersBase::DublinCoreIdentifierBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreIdentifier
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <identifier> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_identifiers)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <identifier> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_identifier, feed.channel.dc_identifiers.size]
