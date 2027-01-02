# targets: RSS::DublinCoreModel::DublinCoreRelation#content RSS::DublinCoreModel::DublinCoreRelation#content= RSS::DublinCoreModel::DublinCoreRelation#full_name RSS::DublinCoreModel::DublinCoreRelation#maker_target RSS::DublinCoreModel::DublinCoreRelation#setup_maker_attributes RSS::DublinCoreModel::DublinCoreRelation#value RSS::DublinCoreModel::DublinCoreRelation#value= RSS::DublinCoreModel::DublinCoreRelation.required_prefix RSS::DublinCoreModel::DublinCoreRelation.required_uri RSS::Maker::DublinCoreModel::DublinCoreRelationsBase::DublinCoreRelationBase#content RSS::Maker::DublinCoreModel::DublinCoreRelationsBase::DublinCoreRelationBase#content= RSS::Maker::DublinCoreModel::DublinCoreRelationsBase::DublinCoreRelationBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreRelationsBase::DublinCoreRelationBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreRelationsBase::DublinCoreRelationBase#value RSS::Maker::DublinCoreModel::DublinCoreRelationsBase::DublinCoreRelationBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreRelation
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <relation> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_relations)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <relation> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_relation, feed.channel.dc_relations.size]
