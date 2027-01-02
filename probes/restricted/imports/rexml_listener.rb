# targets: REXML::SAX2Listener#attlistdecl REXML::SAX2Listener#cdata REXML::SAX2Listener#characters REXML::SAX2Listener#comment REXML::SAX2Listener#doctype REXML::SAX2Listener#elementdecl REXML::SAX2Listener#end_document REXML::SAX2Listener#end_element REXML::SAX2Listener#end_prefix_mapping REXML::SAX2Listener#entitydecl REXML::SAX2Listener#notationdecl REXML::SAX2Listener#processing_instruction REXML::SAX2Listener#progress REXML::SAX2Listener#start_document REXML::SAX2Listener#start_element REXML::SAX2Listener#start_prefix_mapping REXML::SAX2Listener#xmldecl
require "rubygems"
require "rexml/sax2listener"
class LocalSaxListener
  include REXML::SAX2Listener
end
listener = LocalSaxListener.new
attributes = {"id" => "1"}
p [:document, listener.start_document, listener.xmldecl("1.0", "UTF-8", nil)]
p [:doctype, listener.doctype("note", nil, nil, nil), listener.elementdecl("note (#PCDATA)"),
   listener.attlistdecl("note", {"id" => "CDATA"}, "note id CDATA #IMPLIED"),
   listener.entitydecl(["label", "item"]), listener.notationdecl("glyph", "PUBLIC", "local", nil)]
p [:start, listener.start_prefix_mapping("n", "urn:notes"),
   listener.start_element("urn:notes", "note", "n:note", attributes)]
p [:content, listener.characters("item"), listener.cdata("data"),
   listener.processing_instruction("work", "local"), listener.comment("note"), listener.progress(64)]
p [:end, listener.end_element("urn:notes", "note", "n:note"),
   listener.end_prefix_mapping("n"), listener.end_document, attributes]
