# targets: RSS::DublinCoreModel::DublinCoreLanguage#content RSS::DublinCoreModel::DublinCoreLanguage#content= RSS::DublinCoreModel::DublinCoreLanguage#full_name RSS::DublinCoreModel::DublinCoreLanguage#maker_target RSS::DublinCoreModel::DublinCoreLanguage#setup_maker_attributes RSS::DublinCoreModel::DublinCoreLanguage#value RSS::DublinCoreModel::DublinCoreLanguage#value= RSS::DublinCoreModel::DublinCoreLanguage.required_prefix RSS::DublinCoreModel::DublinCoreLanguage.required_uri RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase::DublinCoreLanguageBase#content RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase::DublinCoreLanguageBase#content= RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase::DublinCoreLanguageBase#have_required_values? RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase::DublinCoreLanguageBase#to_feed RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase::DublinCoreLanguageBase#value RSS::Maker::DublinCoreModel::DublinCoreLanguagesBase::DublinCoreLanguageBase#value=
require "rss"
maker = RSS::Maker::RSS20.new
c = RSS::DublinCoreModel::DublinCoreLanguage
x = c.new
p [:empty, c.required_prefix, c.required_uri, x.full_name, x.content]
x.value = "first <language> &"
p [:value, x.content, x.to_s.include?("&amp;")]
x.content = "second λ"
p [:content, x.value]
y = x.maker_target(maker.channel.dc_languages)
p [:new, y.value, y.have_required_values?]
x.setup_maker_attributes(y)
p [:copied, y.content, y.value, !!y.have_required_values?]
y.value = "first <language> &"
p [:changed, y.content, x.content]
y.content = "second λ"
feed = RSS::Rss.new("2.0")
feed.channel = RSS::Rss::Channel.new
y.to_feed(feed, feed.channel)
p [:published, feed.channel.dc_language, feed.channel.dc_languages.size]
