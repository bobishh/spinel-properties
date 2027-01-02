# targets: RSS::DublinCoreModel::DublinCoreSubject#content RSS::DublinCoreModel::DublinCoreSubject#content= RSS::DublinCoreModel::DublinCoreSubject#full_name RSS::DublinCoreModel::DublinCoreSubject#maker_target RSS::DublinCoreModel::DublinCoreSubject#setup_maker_attributes RSS::DublinCoreModel::DublinCoreSubject#value RSS::DublinCoreModel::DublinCoreSubject#value= RSS::DublinCoreModel::DublinCoreSubject.required_prefix RSS::DublinCoreModel::DublinCoreSubject.required_uri RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase::DublinCoreSubjectBase#content RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase::DublinCoreSubjectBase#content= RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase::DublinCoreSubjectBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase::DublinCoreSubjectBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase::DublinCoreSubjectBase#value RSS::Maker::DublinCoreModel::DublinCoreSubjectsBase::DublinCoreSubjectBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreSubject
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <subject> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_subjects)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <subject> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_subject, feed.channel.dc_subjects.size]
