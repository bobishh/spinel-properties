# targets: RSS::DublinCoreModel::DublinCoreDescription#content RSS::DublinCoreModel::DublinCoreDescription#content= RSS::DublinCoreModel::DublinCoreDescription#full_name RSS::DublinCoreModel::DublinCoreDescription#maker_target RSS::DublinCoreModel::DublinCoreDescription#setup_maker_attributes RSS::DublinCoreModel::DublinCoreDescription#value RSS::DublinCoreModel::DublinCoreDescription#value= RSS::DublinCoreModel::DublinCoreDescription.required_prefix RSS::DublinCoreModel::DublinCoreDescription.required_uri RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase::DublinCoreDescriptionBase#content RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase::DublinCoreDescriptionBase#content= RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase::DublinCoreDescriptionBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase::DublinCoreDescriptionBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase::DublinCoreDescriptionBase#value RSS::Maker::DublinCoreModel::DublinCoreDescriptionsBase::DublinCoreDescriptionBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreDescription
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <description> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_descriptions)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <description> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_description, feed.channel.dc_descriptions.size]
