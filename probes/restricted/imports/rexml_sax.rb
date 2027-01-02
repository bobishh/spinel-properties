# targets: REXML::Parsers::SAX2Parser#add_listener REXML::Parsers::SAX2Parser#deafen REXML::Parsers::SAX2Parser#entity_expansion_count REXML::Parsers::SAX2Parser#entity_expansion_limit= REXML::Parsers::SAX2Parser#entity_expansion_text_limit= REXML::Parsers::SAX2Parser#listen REXML::Parsers::SAX2Parser#parse REXML::Parsers::SAX2Parser#source
require "rubygems"
require "rexml/document"
require "rexml/parsers/sax2parser"
class Recorder
  attr_reader :events
  def initialize
    @events = []
  end
  def receive(event)
    @events << event.first
  end
end
parser = REXML::Parsers::SAX2Parser.new('<root xmlns:x="urn:test"><x:item>ok</x:item></root>')
parser.entity_expansion_limit = 8
parser.entity_expansion_text_limit = 256
recorder = Recorder.new
parser.add_listener(recorder)
events = []
removed = proc { |text| events << [:removed, text] }
parser.listen(:characters, &removed)
parser.deafen(&removed)
parser.listen(:start_element) { |uri, local, qualified, attrs| events << [uri, local, qualified, attrs.size] }
parser.listen(:characters) { |text| events << [:text, text] }
parser.parse
p [parser.source.class, events, recorder.events, parser.entity_expansion_count]
