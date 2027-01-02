# targets: RSS::DublinCoreModel::DublinCoreContributor#content RSS::DublinCoreModel::DublinCoreContributor#content= RSS::DublinCoreModel::DublinCoreContributor#full_name RSS::DublinCoreModel::DublinCoreContributor#maker_target RSS::DublinCoreModel::DublinCoreContributor#setup_maker_attributes RSS::DublinCoreModel::DublinCoreContributor#value RSS::DublinCoreModel::DublinCoreContributor#value= RSS::DublinCoreModel::DublinCoreContributor.required_prefix RSS::DublinCoreModel::DublinCoreContributor.required_uri RSS::Maker::DublinCoreModel::DublinCoreContributorsBase::DublinCoreContributorBase#content RSS::Maker::DublinCoreModel::DublinCoreContributorsBase::DublinCoreContributorBase#content= RSS::Maker::DublinCoreModel::DublinCoreContributorsBase::DublinCoreContributorBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreContributorsBase::DublinCoreContributorBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreContributorsBase::DublinCoreContributorBase#value RSS::Maker::DublinCoreModel::DublinCoreContributorsBase::DublinCoreContributorBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreContributor
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <contributor> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_contributors)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <contributor> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_contributor, feed.channel.dc_contributors.size]
