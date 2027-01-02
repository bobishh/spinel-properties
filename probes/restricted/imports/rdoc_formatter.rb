# targets: RDoc::Markup::Formatter#add_regexp_handling_RDOCLINK RDoc::Markup::Formatter#add_regexp_handling_TIDYLINK RDoc::Markup::Formatter#add_tag RDoc::Markup::Formatter#annotate RDoc::Markup::Formatter#convert RDoc::Markup::Formatter#convert_flow RDoc::Markup::Formatter#convert_regexp_handling RDoc::Markup::Formatter#convert_string RDoc::Markup::Formatter#each_attr_tag RDoc::Markup::Formatter#ignore RDoc::Markup::Formatter#in_tt? RDoc::Markup::Formatter#off_tags RDoc::Markup::Formatter#on_tags RDoc::Markup::Formatter#parse_url RDoc::Markup::Formatter#tt? RDoc::Markup::Formatter#tt_tag? RDoc::Markup::Formatter.gen_relative_url RDoc::Markup::Formatter::InlineTag#bit RDoc::Markup::Formatter::InlineTag#bit= RDoc::Markup::Formatter::InlineTag#off RDoc::Markup::Formatter::InlineTag#off= RDoc::Markup::Formatter::InlineTag#on RDoc::Markup::Formatter::InlineTag#on= RDoc::Markup::Formatter::InlineTag.[] RDoc::Markup::Formatter::InlineTag.inspect RDoc::Markup::Formatter::InlineTag.keyword_init? RDoc::Markup::Formatter::InlineTag.members RDoc::Markup::Formatter::InlineTag.new
require "rubygems"
require "rdoc"
require "rdoc/markdown"
mark = RDoc::Markup
formatter = mark::ToJoinedParagraph.new
p mark::Formatter.gen_relative_url("one/a", "two/b")
p formatter.parse_url("rdoc-label:item:anchor")
p formatter.convert_string("plain")
p formatter.convert_flow(["one", "two"])
p formatter.convert("Paragraph")
formatter.add_regexp_handling_RDOCLINK
formatter.add_regexp_handling_TIDYLINK
tag = formatter.add_tag(:TT, "<code>", "</code>").last
p formatter.annotate(tag.on)
p [formatter.tt?(tag), formatter.tt_tag?(tag.bit), formatter.in_tt?]
formatter.each_attr_tag(tag.bit) { |item| p item.on }
out = []
formatter.on_tags(out, mark::AttrChanger.new(tag.bit, 0))
p formatter.convert_regexp_handling(mark::RegexpHandling.new(tag.bit, "plain"))
formatter.off_tags(out, mark::AttrChanger.new(0, tag.bit))
p [out, formatter.ignore("plain")]
type = mark::Formatter::InlineTag
new_tag = type.new(0, "", "")
new_tag.bit = tag.bit
new_tag.on = tag.on
new_tag.off = tag.off
p [type.members, type.inspect, type.keyword_init?, type[new_tag.bit, new_tag.on, new_tag.off] == new_tag]
