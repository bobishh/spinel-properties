# targets: RSS::Atom::Entry#setup_maker RSS::Atom::ContentModel#maker_target RSS::Atom::ContentModel::ClassMethods#content_type RSS::Atom::Feed::Logo#maker_target RSS::Atom::PersonConstruct#maker_target RSS::TaxonomyTopicModel::TaxonomyTopic#maker_target RSS::TaxonomyTopicsModel::TaxonomyTopics#maker_target
require "rss"
m = RSS::Maker::Atom::Feed.new
p [:id, RSS::Atom::Feed::Id.content_type, RSS::Atom::Feed::Id.new.maker_target(m).equal?(m)]
p [:logo, RSS::Atom::Feed::Logo.new.maker_target(m.channel).equal?(m.image)]
p [:author, RSS::Atom::Feed::Author.new.maker_target(m.channel.authors).class]
entry = RSS::Atom::Entry.new
entry.setup_maker(m)
p [:entry, m.items.size]
t = RSS::TaxonomyTopicModel::TaxonomyTopic.new
p [:topic, t.maker_target(m.taxo_topics).class]
p [:topics, RSS::TaxonomyTopicsModel::TaxonomyTopics.new.maker_target(m.channel).equal?(m.channel.taxo_topics)]
