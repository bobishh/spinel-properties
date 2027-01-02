# targets: REXML::Parsers::UltraLightParser#add_listener REXML::Parsers::UltraLightParser#parse REXML::Parsers::UltraLightParser#rewind
require "rubygems"
require "rexml/document"
require "rexml/parsers/ultralightparser"
require "stringio"
class Events
  attr_reader :seen
  def initialize
    @seen = []
  end
  def receive(event)
    @seen << event.first
  end
end
stream = StringIO.new("<row><value>abc</value></row>")
parser = REXML::Parsers::UltraLightParser.new(stream)
listener = Events.new
parser.add_listener(listener)
first = parser.parse
p [:first, first.first[2], listener.seen]
parser.rewind
p [:second, parser.parse.first[2], listener.seen]
