# targets: RSS::ITunesChannelModel::ITunesCategory#itunes_category= RSS::ITunesChannelModel::ITunesCategory#itunes_category RSS::ITunesChannelModel::ITunesCategory#set_itunes_category RSS::ITunesChannelModel::ITunesCategory#text= RSS::ITunesChannelModel::ITunesCategory#text RSS::ITunesChannelModel::ITunesCategory#full_name RSS::ITunesChannelModel::ITunesCategory#itunes_categories RSS::ITunesChannelModel::ITunesCategory.required_prefix RSS::ITunesChannelModel::ITunesCategory.required_uri RSS::ITunesChannelModel::ITunesImage#href= RSS::ITunesChannelModel::ITunesImage#href RSS::ITunesChannelModel::ITunesImage#full_name RSS::ITunesChannelModel::ITunesImage.required_prefix RSS::ITunesChannelModel::ITunesImage.required_uri RSS::ITunesChannelModel::ITunesOwner#itunes_email= RSS::ITunesChannelModel::ITunesOwner#itunes_email RSS::ITunesChannelModel::ITunesOwner#itunes_name= RSS::ITunesChannelModel::ITunesOwner#itunes_name RSS::ITunesChannelModel::ITunesOwner#full_name RSS::ITunesChannelModel::ITunesOwner.required_prefix RSS::ITunesChannelModel::ITunesOwner.required_uri RSS::ITunesItemModel::ITunesDuration#content= RSS::ITunesItemModel::ITunesDuration#content RSS::ITunesItemModel::ITunesDuration#hour= RSS::ITunesItemModel::ITunesDuration#hour RSS::ITunesItemModel::ITunesDuration#minute= RSS::ITunesItemModel::ITunesDuration#minute RSS::ITunesItemModel::ITunesDuration#second= RSS::ITunesItemModel::ITunesDuration#second RSS::ITunesItemModel::ITunesDuration#value= RSS::ITunesItemModel::ITunesDuration#value RSS::ITunesItemModel::ITunesDuration#full_name RSS::ITunesItemModel::ITunesDuration.required_prefix RSS::ITunesItemModel::ITunesDuration.required_uri RSS::ITunesItemModel::ITunesImage#href= RSS::ITunesItemModel::ITunesImage#href RSS::ITunesItemModel::ITunesImage#full_name RSS::ITunesItemModel::ITunesImage.required_prefix RSS::ITunesItemModel::ITunesImage.required_uri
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
x = RSS::ITunesChannelModel::ITunesCategory.new
p [:receiver, x.class]
p [:before, :itunes_category, field_value(x.itunes_category)]
v = RSS::ITunesChannelModel::ITunesCategory.new
x.itunes_category = v
p [:after, :itunes_category, field_value(x.itunes_category), x.itunes_category.equal?(v)]
x.set_itunes_category(RSS::ITunesChannelModel::ITunesCategory.new)
p [:again, :itunes_category, field_value(x.itunes_category)]
p [:before, :text, field_value(x.text)]
v = "A & <B>"
x.text = v
p [:after, :text, field_value(x.text), x.text.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:itunes_categories, field_value(x.itunes_categories)]
p [:required_prefix, RSS::ITunesChannelModel::ITunesCategory.required_prefix]
p [:required_uri, RSS::ITunesChannelModel::ITunesCategory.required_uri]

x = RSS::ITunesChannelModel::ITunesImage.new
p [:receiver, x.class]
p [:before, :href, field_value(x.href)]
v = "https://example.invalid/x?a=1&b=2"
x.href = v
p [:after, :href, field_value(x.href), x.href.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:required_prefix, RSS::ITunesChannelModel::ITunesImage.required_prefix]
p [:required_uri, RSS::ITunesChannelModel::ITunesImage.required_uri]

x = RSS::ITunesChannelModel::ITunesOwner.new
p [:receiver, x.class]
p [:before, :itunes_email, field_value(x.itunes_email)]
v = "A & <B>"
x.itunes_email = v
p [:after, :itunes_email, field_value(x.itunes_email), x.itunes_email.equal?(v)]
p [:before, :itunes_name, field_value(x.itunes_name)]
v = "A & <B>"
x.itunes_name = v
p [:after, :itunes_name, field_value(x.itunes_name), x.itunes_name.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:required_prefix, RSS::ITunesChannelModel::ITunesOwner.required_prefix]
p [:required_uri, RSS::ITunesChannelModel::ITunesOwner.required_uri]

x = RSS::ITunesItemModel::ITunesDuration.new
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "03:02"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :hour, field_value(x.hour)]
v = 3
x.hour = v
p [:after, :hour, field_value(x.hour), x.hour.equal?(v)]
p [:before, :minute, field_value(x.minute)]
v = 3
x.minute = v
p [:after, :minute, field_value(x.minute), x.minute.equal?(v)]
p [:before, :second, field_value(x.second)]
v = 3
x.second = v
p [:after, :second, field_value(x.second), x.second.equal?(v)]
p [:before, :value, field_value(x.value)]
v = "03:02"
x.value = v
p [:after, :value, field_value(x.value), x.value.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:required_prefix, RSS::ITunesItemModel::ITunesDuration.required_prefix]
p [:required_uri, RSS::ITunesItemModel::ITunesDuration.required_uri]

x = RSS::ITunesItemModel::ITunesImage.new
p [:receiver, x.class]
p [:before, :href, field_value(x.href)]
v = "https://example.invalid/x?a=1&b=2"
x.href = v
p [:after, :href, field_value(x.href), x.href.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:required_prefix, RSS::ITunesItemModel::ITunesImage.required_prefix]
p [:required_uri, RSS::ITunesItemModel::ITunesImage.required_uri]
