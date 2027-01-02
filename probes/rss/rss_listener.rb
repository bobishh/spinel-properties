# targets: RSS::ListenerMixin#do_validate RSS::ListenerMixin#do_validate= RSS::ListenerMixin#ignore_unknown_element RSS::ListenerMixin#ignore_unknown_element= RSS::ListenerMixin#instruction RSS::ListenerMixin#rss RSS::ListenerMixin#tag_end RSS::ListenerMixin#tag_start RSS::ListenerMixin#text RSS::ListenerMixin#xmldecl RSS::REXMLListener#cdata RSS::REXMLListener#xmldecl RSS::REXMLListener.raise_for_undefined_entity?
require "rss"
l = RSS::REXMLListener.new
l.do_validate = false
l.ignore_unknown_element = true
p [:settings, l.do_validate, l.ignore_unknown_element, l.rss, RSS::REXMLListener.raise_for_undefined_entity?]
l.xmldecl("1.0", "UTF-8", "yes")
l.instruction("sample", "data")
l.tag_start("rss", {"version" => "2.0"})
l.tag_start("channel", {})
l.tag_start("title", {})
l.text("A")
l.cdata(" & B")
l.tag_end("title")
l.tag_end("channel")
l.tag_end("rss")
p [:rss, l.rss.channel.title]
