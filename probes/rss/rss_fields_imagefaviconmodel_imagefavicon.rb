# targets: RSS::ImageFaviconModel::ImageFavicon#about= RSS::ImageFaviconModel::ImageFavicon#about RSS::ImageFaviconModel::ImageFavicon#date= RSS::ImageFaviconModel::ImageFavicon#date RSS::ImageFaviconModel::ImageFavicon#image_size= RSS::ImageFaviconModel::ImageFavicon#image_size RSS::ImageFaviconModel::ImageFavicon#size= RSS::ImageFaviconModel::ImageFavicon#size RSS::ImageFaviconModel::ImageFavicon#full_name RSS::ImageFaviconModel::ImageFavicon.required_prefix RSS::ImageFaviconModel::ImageFavicon.required_uri RSS::ImageItemModel::ImageItem#about= RSS::ImageItemModel::ImageItem#about RSS::ImageItemModel::ImageItem#date= RSS::ImageItemModel::ImageItem#date RSS::ImageItemModel::ImageItem#height= RSS::ImageItemModel::ImageItem#height RSS::ImageItemModel::ImageItem#image_height= RSS::ImageItemModel::ImageItem#image_height RSS::ImageItemModel::ImageItem#image_width= RSS::ImageItemModel::ImageItem#image_width RSS::ImageItemModel::ImageItem#resource= RSS::ImageItemModel::ImageItem#resource RSS::ImageItemModel::ImageItem#width= RSS::ImageItemModel::ImageItem#width RSS::ImageItemModel::ImageItem#full_name RSS::ImageItemModel::ImageItem.required_prefix RSS::ImageItemModel::ImageItem.required_uri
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
x = RSS::ImageFaviconModel::ImageFavicon.new
p [:receiver, x.class]
p [:before, :about, field_value(x.about)]
v = "https://example.invalid/x?a=1&b=2"
x.about = v
p [:after, :about, field_value(x.about), x.about.equal?(v)]
p [:before, :date, field_value(x.date)]
v = Time.utc(2024,2,29)
x.date = v
p [:after, :date, field_value(x.date), x.date.equal?(v)]
p [:before, :image_size, field_value(x.image_size)]
v = "small"
x.image_size = v
p [:after, :image_size, field_value(x.image_size), x.image_size.equal?(v)]
p [:before, :size, field_value(x.size)]
v = "small"
x.size = v
p [:after, :size, field_value(x.size), x.size.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:required_prefix, RSS::ImageFaviconModel::ImageFavicon.required_prefix]
p [:required_uri, RSS::ImageFaviconModel::ImageFavicon.required_uri]

x = RSS::ImageItemModel::ImageItem.new
p [:receiver, x.class]
p [:before, :about, field_value(x.about)]
v = "https://example.invalid/x?a=1&b=2"
x.about = v
p [:after, :about, field_value(x.about), x.about.equal?(v)]
p [:before, :date, field_value(x.date)]
v = Time.utc(2024,2,29)
x.date = v
p [:after, :date, field_value(x.date), x.date.equal?(v)]
p [:before, :height, field_value(x.height)]
v = 3
x.height = v
p [:after, :height, field_value(x.height), x.height.equal?(v)]
p [:before, :image_height, field_value(x.image_height)]
v = 3
x.image_height = v
p [:after, :image_height, field_value(x.image_height), x.image_height.equal?(v)]
p [:before, :image_width, field_value(x.image_width)]
v = 3
x.image_width = v
p [:after, :image_width, field_value(x.image_width), x.image_width.equal?(v)]
p [:before, :resource, field_value(x.resource)]
v = "https://example.invalid/x?a=1&b=2"
x.resource = v
p [:after, :resource, field_value(x.resource), x.resource.equal?(v)]
p [:before, :width, field_value(x.width)]
v = 3
x.width = v
p [:after, :width, field_value(x.width), x.width.equal?(v)]
p [:full_name, field_value(x.full_name)]
p [:required_prefix, RSS::ImageItemModel::ImageItem.required_prefix]
p [:required_uri, RSS::ImageItemModel::ImageItem.required_uri]
