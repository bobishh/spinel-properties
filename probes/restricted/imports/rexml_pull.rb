# targets: REXML::Parsers::PullEvent#[] REXML::Parsers::PullEvent#attlistdecl? REXML::Parsers::PullEvent#cdata? REXML::Parsers::PullEvent#comment? REXML::Parsers::PullEvent#doctype? REXML::Parsers::PullEvent#elementdecl? REXML::Parsers::PullEvent#end_element? REXML::Parsers::PullEvent#entity? REXML::Parsers::PullEvent#entitydecl? REXML::Parsers::PullEvent#error? REXML::Parsers::PullEvent#event_type REXML::Parsers::PullEvent#inspect REXML::Parsers::PullEvent#instruction? REXML::Parsers::PullEvent#notationdecl? REXML::Parsers::PullEvent#start_element? REXML::Parsers::PullEvent#text? REXML::Parsers::PullEvent#xmldecl? REXML::Parsers::PullParser#add_listener REXML::Parsers::PullParser#each REXML::Parsers::PullParser#empty? REXML::Parsers::PullParser#entity REXML::Parsers::PullParser#entity_expansion_count REXML::Parsers::PullParser#entity_expansion_limit= REXML::Parsers::PullParser#entity_expansion_text_limit= REXML::Parsers::PullParser#has_next? REXML::Parsers::PullParser#peek REXML::Parsers::PullParser#pull REXML::Parsers::PullParser#reset REXML::Parsers::PullParser#source REXML::Parsers::PullParser#unshift
require "rubygems"
require "rexml/document"
require "rexml/parsers/pullparser"
xml = '<?xml version="1.0"?><!DOCTYPE note [<!ELEMENT note (#PCDATA)><!ATTLIST note id CDATA #IMPLIED><!ENTITY label "item">]><note id="1"><?work local?><!--hello-->text<![CDATA[value]]>&label;</note>'
parser = REXML::Parsers::PullParser.new(xml)
parser.entity_expansion_limit = 8
parser.entity_expansion_text_limit = 256
p [:source, parser.source.class, parser.empty?, parser.has_next?]
listener = []
p [:registered, parser.add_listener(listener).include?(listener)]
first = parser.peek
event = parser.pull
parser.unshift(event)
p [:replay, first.equal?(event), parser.pull.equal?(event), first.inspect, first.xmldecl?]
parser.each do |item|
  p [item.event_type, item[0], item.start_element?, item.end_element?, item.text?,
     item.instruction?, item.comment?, item.doctype?, item.attlistdecl?, item.elementdecl?,
     item.entitydecl?, item.notationdecl?, item.entity?, item.cdata?, item.error?]
end
p [:entity, parser.entity("label", {"label" => "local"}), parser.entity_expansion_count]
parser.reset
p [:reset, parser.has_next?, parser.empty?]
