# targets: RSS::Maker::ChannelBase::AuthorsBase::AuthorBase#email= RSS::Maker::ChannelBase::AuthorsBase::AuthorBase#email RSS::Maker::ChannelBase::AuthorsBase::AuthorBase#name= RSS::Maker::ChannelBase::AuthorsBase::AuthorBase#name RSS::Maker::ChannelBase::AuthorsBase::AuthorBase#uri= RSS::Maker::ChannelBase::AuthorsBase::AuthorBase#uri RSS::Maker::ChannelBase::CategoriesBase::CategoryBase#content= RSS::Maker::ChannelBase::CategoriesBase::CategoryBase#content RSS::Maker::ChannelBase::CategoriesBase::CategoryBase#domain= RSS::Maker::ChannelBase::CategoriesBase::CategoryBase#domain RSS::Maker::ChannelBase::CategoriesBase::CategoryBase#label= RSS::Maker::ChannelBase::CategoriesBase::CategoryBase#label RSS::Maker::ChannelBase::CategoriesBase::CategoryBase#scheme= RSS::Maker::ChannelBase::CategoriesBase::CategoryBase#scheme RSS::Maker::ChannelBase::CategoriesBase::CategoryBase#term= RSS::Maker::ChannelBase::CategoriesBase::CategoryBase#term RSS::Maker::ChannelBase::CloudBase#domain= RSS::Maker::ChannelBase::CloudBase#domain RSS::Maker::ChannelBase::CloudBase#path= RSS::Maker::ChannelBase::CloudBase#path RSS::Maker::ChannelBase::CloudBase#port= RSS::Maker::ChannelBase::CloudBase#port RSS::Maker::ChannelBase::CloudBase#protocol= RSS::Maker::ChannelBase::CloudBase#protocol RSS::Maker::ChannelBase::CloudBase#registerProcedure= RSS::Maker::ChannelBase::CloudBase#registerProcedure RSS::Maker::ChannelBase::ContributorsBase::ContributorBase#email= RSS::Maker::ChannelBase::ContributorsBase::ContributorBase#email RSS::Maker::ChannelBase::ContributorsBase::ContributorBase#name= RSS::Maker::ChannelBase::ContributorsBase::ContributorBase#name RSS::Maker::ChannelBase::ContributorsBase::ContributorBase#uri= RSS::Maker::ChannelBase::ContributorsBase::ContributorBase#uri RSS::Maker::ChannelBase::CopyrightBase#content= RSS::Maker::ChannelBase::CopyrightBase#content RSS::Maker::ChannelBase::CopyrightBase#type= RSS::Maker::ChannelBase::CopyrightBase#type RSS::Maker::ChannelBase::CopyrightBase#xhtml RSS::Maker::ChannelBase::CopyrightBase#xml_content RSS::Maker::ChannelBase::DescriptionBase#content= RSS::Maker::ChannelBase::DescriptionBase#content RSS::Maker::ChannelBase::DescriptionBase#type= RSS::Maker::ChannelBase::DescriptionBase#type RSS::Maker::ChannelBase::DescriptionBase#xhtml RSS::Maker::ChannelBase::DescriptionBase#xml_content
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
x = RSS::Maker::RSS20::Channel::Authors::Author.new(maker)
p [:receiver, x.class]
p [:before, :email, field_value(x.email)]
v = "A & <B>"
x.email = v
p [:after, :email, field_value(x.email), x.email.equal?(v)]
p [:before, :name, field_value(x.name)]
v = "A & <B>"
x.name = v
p [:after, :name, field_value(x.name), x.name.equal?(v)]
p [:before, :uri, field_value(x.uri)]
v = "https://example.invalid/x?a=1&b=2"
x.uri = v
p [:after, :uri, field_value(x.uri), x.uri.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::Categories::Category.new(maker)
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :domain, field_value(x.domain)]
v = "A & <B>"
x.domain = v
p [:after, :domain, field_value(x.domain), x.domain.equal?(v)]
p [:before, :label, field_value(x.label)]
v = "A & <B>"
x.label = v
p [:after, :label, field_value(x.label), x.label.equal?(v)]
p [:before, :scheme, field_value(x.scheme)]
v = "https://example.invalid/x?a=1&b=2"
x.scheme = v
p [:after, :scheme, field_value(x.scheme), x.scheme.equal?(v)]
p [:before, :term, field_value(x.term)]
v = "A & <B>"
x.term = v
p [:after, :term, field_value(x.term), x.term.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::Cloud.new(maker)
p [:receiver, x.class]
p [:before, :domain, field_value(x.domain)]
v = "A & <B>"
x.domain = v
p [:after, :domain, field_value(x.domain), x.domain.equal?(v)]
p [:before, :path, field_value(x.path)]
v = "A & <B>"
x.path = v
p [:after, :path, field_value(x.path), x.path.equal?(v)]
p [:before, :port, field_value(x.port)]
v = 3
x.port = v
p [:after, :port, field_value(x.port), x.port.equal?(v)]
p [:before, :protocol, field_value(x.protocol)]
v = "A & <B>"
x.protocol = v
p [:after, :protocol, field_value(x.protocol), x.protocol.equal?(v)]
p [:before, :registerProcedure, field_value(x.registerProcedure)]
v = "A & <B>"
x.registerProcedure = v
p [:after, :registerProcedure, field_value(x.registerProcedure), x.registerProcedure.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::Contributors::Contributor.new(maker)
p [:receiver, x.class]
p [:before, :email, field_value(x.email)]
v = "A & <B>"
x.email = v
p [:after, :email, field_value(x.email), x.email.equal?(v)]
p [:before, :name, field_value(x.name)]
v = "A & <B>"
x.name = v
p [:after, :name, field_value(x.name), x.name.equal?(v)]
p [:before, :uri, field_value(x.uri)]
v = "https://example.invalid/x?a=1&b=2"
x.uri = v
p [:after, :uri, field_value(x.uri), x.uri.equal?(v)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::Copyright.new(maker)
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :type, field_value(x.type)]
v = "html"
x.type = v
p [:after, :type, field_value(x.type), x.type.equal?(v)]
p [:xhtml, field_value(x.xhtml)]
p [:xml_content, field_value(x.xml_content)]

maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Channel::Description.new(maker)
p [:receiver, x.class]
p [:before, :content, field_value(x.content)]
v = "A & <B>"
x.content = v
p [:after, :content, field_value(x.content), x.content.equal?(v)]
p [:before, :type, field_value(x.type)]
v = "html"
x.type = v
p [:after, :type, field_value(x.type), x.type.equal?(v)]
p [:xhtml, field_value(x.xhtml)]
p [:xml_content, field_value(x.xml_content)]
