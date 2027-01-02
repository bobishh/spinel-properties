# targets: REXML::StreamListener#attlistdecl REXML::StreamListener#cdata REXML::StreamListener#comment REXML::StreamListener#doctype REXML::StreamListener#doctype_end REXML::StreamListener#elementdecl REXML::StreamListener#entity REXML::StreamListener#entitydecl REXML::StreamListener#instruction REXML::StreamListener#notationdecl REXML::StreamListener#tag_end REXML::StreamListener#tag_start REXML::StreamListener#text REXML::StreamListener#xmldecl
require "rss"
listener = Object.new.extend(REXML::StreamListener)
p [:start, listener.xmldecl("1.0", "UTF-8", nil), listener.tag_start("a", {"id"=>"1"})]
p [:data, listener.cdata("<&>"), listener.text("text"), listener.comment("comment"), listener.instruction("test","x")]
p [:declarations, listener.doctype("root",nil,nil,nil), listener.elementdecl("text"), listener.attlistdecl("root", {}, "attr")]
p [:entities, listener.entity("amp"), listener.entitydecl("value"), listener.notationdecl("text"), listener.doctype_end]
p [:end, listener.tag_end("a")]
