# targets: RSS::Maker::ImageBase#description= RSS::Maker::ImageBase#description RSS::Maker::ImageBase#height= RSS::Maker::ImageBase#height RSS::Maker::ImageBase#title= RSS::Maker::ImageBase#title RSS::Maker::ImageBase#url= RSS::Maker::ImageBase#url RSS::Maker::ImageBase#width= RSS::Maker::ImageBase#width RSS::Maker::ImageBase#link RSS::Maker::ImageFaviconModel::ImageFaviconBase#about= RSS::Maker::ImageFaviconModel::ImageFaviconBase#about RSS::Maker::ImageFaviconModel::ImageFaviconBase#image_size= RSS::Maker::ImageFaviconModel::ImageFaviconBase#image_size RSS::Maker::ImageFaviconModel::ImageFaviconBase#size= RSS::Maker::ImageFaviconModel::ImageFaviconBase#size RSS::Maker::ImageFaviconModel::ImageFaviconBase#have_required_values? RSS::Maker::ImageItemModel::ImageItemBase#about= RSS::Maker::ImageItemModel::ImageItemBase#about RSS::Maker::ImageItemModel::ImageItemBase#height= RSS::Maker::ImageItemModel::ImageItemBase#height RSS::Maker::ImageItemModel::ImageItemBase#image_height= RSS::Maker::ImageItemModel::ImageItemBase#image_height RSS::Maker::ImageItemModel::ImageItemBase#image_width= RSS::Maker::ImageItemModel::ImageItemBase#image_width RSS::Maker::ImageItemModel::ImageItemBase#resource= RSS::Maker::ImageItemModel::ImageItemBase#resource RSS::Maker::ImageItemModel::ImageItemBase#width= RSS::Maker::ImageItemModel::ImageItemBase#width RSS::Maker::ImageItemModel::ImageItemBase#have_required_values?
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
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Image.new(maker)
p [:receiver, x.class]
p [:before, :description, field_value(x.description)]
v = "A & <B>"
x.description = v
p [:after, :description, field_value(x.description), x.description.equal?(v)]
p [:before, :height, field_value(x.height)]
v = 3
x.height = v
p [:after, :height, field_value(x.height), x.height.equal?(v)]
p [:before, :title, field_value(x.title)]
v = "A & <B>"
x.title = v
p [:after, :title, field_value(x.title), x.title.equal?(v)]
p [:before, :url, field_value(x.url)]
v = "https://example.invalid/x?a=1&b=2"
x.url = v
p [:after, :url, field_value(x.url), x.url.equal?(v)]
p [:before, :width, field_value(x.width)]
v = 3
x.width = v
p [:after, :width, field_value(x.width), x.width.equal?(v)]
p [:link, field_value(x.link)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::ImageFavicon.new(maker)
p [:receiver, x.class]
p [:before, :about, field_value(x.about)]
v = "https://example.invalid/x?a=1&b=2"
x.about = v
p [:after, :about, field_value(x.about), x.about.equal?(v)]
p [:before, :image_size, field_value(x.image_size)]
v = "small"
x.image_size = v
p [:after, :image_size, field_value(x.image_size), x.image_size.equal?(v)]
p [:before, :size, field_value(x.size)]
v = "small"
x.size = v
p [:after, :size, field_value(x.size), x.size.equal?(v)]
p [:have_required_values?, field_value(x.have_required_values?)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items::Item::ImageItem.new(maker)
p [:receiver, x.class]
p [:before, :about, field_value(x.about)]
v = "https://example.invalid/x?a=1&b=2"
x.about = v
p [:after, :about, field_value(x.about), x.about.equal?(v)]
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
p [:have_required_values?, field_value(x.have_required_values?)]
