# targets: RSS::DublinCoreModel::DublinCoreRights#content RSS::DublinCoreModel::DublinCoreRights#content= RSS::DublinCoreModel::DublinCoreRights#full_name RSS::DublinCoreModel::DublinCoreRights#maker_target RSS::DublinCoreModel::DublinCoreRights#setup_maker_attributes RSS::DublinCoreModel::DublinCoreRights#value RSS::DublinCoreModel::DublinCoreRights#value= RSS::DublinCoreModel::DublinCoreRights.required_prefix RSS::DublinCoreModel::DublinCoreRights.required_uri RSS::Maker::DublinCoreModel::DublinCoreRightsListBase::DublinCoreRightsBase#content RSS::Maker::DublinCoreModel::DublinCoreRightsListBase::DublinCoreRightsBase#content= RSS::Maker::DublinCoreModel::DublinCoreRightsListBase::DublinCoreRightsBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreRightsListBase::DublinCoreRightsBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreRightsListBase::DublinCoreRightsBase#value RSS::Maker::DublinCoreModel::DublinCoreRightsListBase::DublinCoreRightsBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreRights
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <rights> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_rights_list)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <rights> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_rights, feed.channel.dc_rights_list.size]
