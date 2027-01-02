# targets: RSS::BaseParser#do_validate RSS::BaseParser#do_validate= RSS::BaseParser#ignore_unknown_element RSS::BaseParser#ignore_unknown_element= RSS::BaseParser#parse RSS::BaseParser#rss RSS::BaseParser.raise_for_undefined_entity? RSS::Parser#do_validate RSS::Parser#do_validate= RSS::Parser#ignore_unknown_element RSS::Parser#ignore_unknown_element= RSS::Parser#parse RSS::Parser#rss RSS::Parser.default_parser RSS::Parser.default_parser= RSS::Parser.parse RSS::REXMLParser.listener
require "rss"
src = '<rss version="2.0"><channel><title>A &amp; B</title><link>urn:x</link><description>δ</description></channel></rss>'
p [:default, RSS::Parser.default_parser, RSS::REXMLParser.listener, RSS::REXMLParser.raise_for_undefined_entity?]
RSS::Parser.default_parser = RSS::REXMLParser
[RSS::Parser.new(src), RSS::REXMLParser.new(src)].each do |parser|
  parser.do_validate = true
  parser.ignore_unknown_element = false
  p [:settings, parser.do_validate, parser.ignore_unknown_element, parser.rss.nil?]
  value = parser.parse
  p [:parsed, parser.rss.equal?(value), parser.rss.channel.title]
end
begin
  RSS::Parser.parse('<rss version="2.0"><channel/></rss>')
rescue RSS::Error => e
  p [:missing, e.class]
end
