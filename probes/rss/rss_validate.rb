# targets: RSS::Element#convert RSS::Element#converter= RSS::Element#do_validate RSS::Element#do_validate= RSS::Element#full_name RSS::Element#have_xml_content? RSS::Element#need_base64_encode? RSS::Element#parent RSS::Element#parent= RSS::Element#set_next_element RSS::Element#tag_name RSS::Element#to_s RSS::Element#valid? RSS::Element#validate RSS::Element#validate_for_stream RSS::SetupMaker#setup_maker
require "rss"
c = RSS::Rss::Channel.new
c.do_validate = true
c.parent = RSS::Rss.new("2.0")
p [:before, c.parent.class, c.do_validate, c.full_name, c.tag_name, c.valid?, c.have_xml_content?, c.need_base64_encode?]
c.converter = RSS::Converter.new("UTF-8")
p [:converted, c.convert("λ")]
begin
  c.validate_for_stream([])
rescue RSS::Error => e
  p [:empty, e.class]
end
c.title = "A & B"
c.link = "urn:example"
c.description = "text"
item = RSS::Rss::Channel::Item.new
item.title = "item"
c.set_next_element("item", item)
p [:valid, c.valid?, c.validate.class, c.to_s.include?("&amp;"), c.items.first.equal?(item)]
maker = RSS::Maker::RSS20.new
c.setup_maker(maker)
p [:copy, maker.channel.title, maker.items.size]
