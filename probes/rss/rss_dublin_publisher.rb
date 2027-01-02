# targets: RSS::DublinCoreModel::DublinCorePublisher#content RSS::DublinCoreModel::DublinCorePublisher#content= RSS::DublinCoreModel::DublinCorePublisher#full_name RSS::DublinCoreModel::DublinCorePublisher#maker_target RSS::DublinCoreModel::DublinCorePublisher#setup_maker_attributes RSS::DublinCoreModel::DublinCorePublisher#value RSS::DublinCoreModel::DublinCorePublisher#value= RSS::DublinCoreModel::DublinCorePublisher.required_prefix RSS::DublinCoreModel::DublinCorePublisher.required_uri RSS::Maker::DublinCoreModel::DublinCorePublishersBase::DublinCorePublisherBase#content RSS::Maker::DublinCoreModel::DublinCorePublishersBase::DublinCorePublisherBase#content= RSS::Maker::DublinCoreModel::DublinCorePublishersBase::DublinCorePublisherBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCorePublishersBase::DublinCorePublisherBase#to_feed RSS::Maker::DublinCoreModel::DublinCorePublishersBase::DublinCorePublisherBase#value RSS::Maker::DublinCoreModel::DublinCorePublishersBase::DublinCorePublisherBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCorePublisher
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <publisher> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_publishers)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <publisher> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_publisher, feed.channel.dc_publishers.size]
