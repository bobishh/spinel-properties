# targets: RSS::TaxonomyTopicModel::TaxonomyTopic#about= RSS::TaxonomyTopicModel::TaxonomyTopic#about RSS::TaxonomyTopicModel::TaxonomyTopic#date= RSS::TaxonomyTopicModel::TaxonomyTopic#date RSS::TaxonomyTopicModel::TaxonomyTopic#taxo_link= RSS::TaxonomyTopicModel::TaxonomyTopic#taxo_link RSS::TaxonomyTopicModel::TaxonomyTopic#taxo_topics= RSS::TaxonomyTopicModel::TaxonomyTopic#taxo_topics RSS::TaxonomyTopicModel::TaxonomyTopic#full_name RSS::TaxonomyTopicModel::TaxonomyTopic.required_prefix RSS::TaxonomyTopicModel::TaxonomyTopic.required_uri RSS::TaxonomyTopicsModel::TaxonomyTopics#Bag= RSS::TaxonomyTopicsModel::TaxonomyTopics#Bag RSS::TaxonomyTopicsModel::TaxonomyTopics#full_name RSS::TaxonomyTopicsModel::TaxonomyTopics#resources RSS::TaxonomyTopicsModel::TaxonomyTopics.required_prefix RSS::TaxonomyTopicsModel::TaxonomyTopics.required_uri RSS::TrackBackModel10::TrackBackAbout#resource= RSS::TrackBackModel10::TrackBackAbout#resource RSS::TrackBackModel10::TrackBackAbout#value= RSS::TrackBackModel10::TrackBackAbout#value RSS::TrackBackModel10::TrackBackAbout#full_name RSS::TrackBackModel10::TrackBackAbout.required_prefix RSS::TrackBackModel10::TrackBackAbout.required_uri RSS::TrackBackModel10::TrackBackPing#resource= RSS::TrackBackModel10::TrackBackPing#resource RSS::TrackBackModel10::TrackBackPing#value= RSS::TrackBackModel10::TrackBackPing#value RSS::TrackBackModel10::TrackBackPing#full_name RSS::TrackBackModel10::TrackBackPing.required_prefix RSS::TrackBackModel10::TrackBackPing.required_uri RSS::TrackBackModel20::TrackBackAbout#content= RSS::TrackBackModel20::TrackBackAbout#content RSS::TrackBackModel20::TrackBackAbout#value= RSS::TrackBackModel20::TrackBackAbout#value RSS::TrackBackModel20::TrackBackAbout#full_name RSS::TrackBackModel20::TrackBackAbout.required_prefix RSS::TrackBackModel20::TrackBackAbout.required_uri RSS::TrackBackModel20::TrackBackPing#content= RSS::TrackBackModel20::TrackBackPing#content RSS::TrackBackModel20::TrackBackPing#value= RSS::TrackBackModel20::TrackBackPing#value RSS::TrackBackModel20::TrackBackPing#full_name RSS::TrackBackModel20::TrackBackPing.required_prefix RSS::TrackBackModel20::TrackBackPing.required_uri
require "rss"
def field_value(v)
  case v
  when String, Integer, TrueClass, FalseClass, NilClass, Symbol then v
  when Time then v.to_i
  when Array then [v.size, v.first.class]
  when RSS::Element then [v.class, v.parent.nil?]
  else v.class
  end
end
x = RSS::TaxonomyTopicModel::TaxonomyTopic.new
p [:receiver, x.class]
p [:before, :about, field_value(x.about)]
v = "https://example.invalid/x?a=1&b=2"
x.about = v
p [:after, :about, field_value(x.about), x.about.equal?(v)]
p [:before, :date, field_value(x.date)]
v = Time.utc(2024,2,29)
x.date = v
p [:after, :date, field_value(x.date), x.date.equal?(v)]
p [:before, :taxo_link, field_value(x.taxo_link)]
v = "https://example.invalid/x?a=1&b=2"
x.taxo_link = v
p [:after, :taxo_link, field_value(x.taxo_link), x.taxo_link.equal?(v)]
p [:before, :taxo_topics, field_value(x.taxo_topics)]
v = RSS::TaxonomyTopicsModel::TaxonomyTopics.new
x.taxo_topics = v
p [:after, :taxo_topics, field_value(x.taxo_topics), x.taxo_topics.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:required_prefix, RSS::TaxonomyTopicModel::TaxonomyTopic.required_prefix]
p [:required_uri, RSS::TaxonomyTopicModel::TaxonomyTopic.required_uri]

x = RSS::TaxonomyTopicsModel::TaxonomyTopics.new
p [:receiver, x.class]
p [:before, :Bag, field_value(x.Bag)]
v = RSS::RDF::Bag.new
x.Bag = v
p [:after, :Bag, field_value(x.Bag), x.Bag.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:resources, field_value(x.resources)]
p [:required_prefix, RSS::TaxonomyTopicsModel::TaxonomyTopics.required_prefix]
p [:required_uri, RSS::TaxonomyTopicsModel::TaxonomyTopics.required_uri]

x = RSS::TrackBackModel10::TrackBackAbout.new
p [:receiver, x.class]
p [:before, :resource, field_value(x.resource)]
v = "https://example.invalid/x?a=1&b=2"
x.resource = v
p [:after, :resource, field_value(x.resource), x.resource.equal?(v)]
p [:before, :value, field_value(x.value)]
v = "A & <B>"
x.value = v
p [:after, :value, field_value(x.value), x.value.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:required_prefix, RSS::TrackBackModel10::TrackBackAbout.required_prefix]
p [:required_uri, RSS::TrackBackModel10::TrackBackAbout.required_uri]

x = RSS::TrackBackModel10::TrackBackPing.new
p [:receiver, x.class]
p [:before, :resource, field_value(x.resource)]
v = "https://example.invalid/x?a=1&b=2"
x.resource = v
p [:after, :resource, field_value(x.resource), x.resource.equal?(v)]
p [:before, :value, field_value(x.value)]
v = "A & <B>"
x.value = v
p [:after, :value, field_value(x.value), x.value.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:required_prefix, RSS::TrackBackModel10::TrackBackPing.required_prefix]
p [:required_uri, RSS::TrackBackModel10::TrackBackPing.required_uri]

x = RSS::TrackBackModel20::TrackBackAbout.new
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :value, field_value(x.value)]
v = "A & <B>"
x.value = v
p [:after, :value, field_value(x.value), x.value.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:required_prefix, RSS::TrackBackModel20::TrackBackAbout.required_prefix]
p [:required_uri, RSS::TrackBackModel20::TrackBackAbout.required_uri]

x = RSS::TrackBackModel20::TrackBackPing.new
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :value, field_value(x.value)]
v = "A & <B>"
x.value = v
p [:after, :value, field_value(x.value), x.value.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:required_prefix, RSS::TrackBackModel20::TrackBackPing.required_prefix]
p [:required_uri, RSS::TrackBackModel20::TrackBackPing.required_uri]
