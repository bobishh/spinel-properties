# targets: RSS::DublinCoreModel::DublinCoreCoverage#content RSS::DublinCoreModel::DublinCoreCoverage#content= RSS::DublinCoreModel::DublinCoreCoverage#full_name RSS::DublinCoreModel::DublinCoreCoverage#maker_target RSS::DublinCoreModel::DublinCoreCoverage#setup_maker_attributes RSS::DublinCoreModel::DublinCoreCoverage#value RSS::DublinCoreModel::DublinCoreCoverage#value= RSS::DublinCoreModel::DublinCoreCoverage.required_prefix RSS::DublinCoreModel::DublinCoreCoverage.required_uri RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase::DublinCoreCoverageBase#content RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase::DublinCoreCoverageBase#content= RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase::DublinCoreCoverageBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase::DublinCoreCoverageBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase::DublinCoreCoverageBase#value RSS::Maker::DublinCoreModel::DublinCoreCoveragesBase::DublinCoreCoverageBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreCoverage
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <coverage> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_coverages)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <coverage> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_coverage, feed.channel.dc_coverages.size]
