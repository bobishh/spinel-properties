# targets: REXML::Parsers::StreamParser#add_listener REXML::Parsers::StreamParser#entity_expansion_count REXML::Parsers::StreamParser#parse REXML::Parsers::TreeParser#add_listener REXML::Parsers::TreeParser#parse
require "rexml/document"
require "rexml/parsers/streamparser"
require "rexml/streamlistener"
class Events
  include REXML::StreamListener
  attr_reader :seen
  def initialize
    @seen = []
  end
  def tag_start(name, attrs)
    @seen << name
  end
  def receive(event)
    @seen << event.first
  end
end
xml = "<r><x/>text</r>"
first = Events.new
other = Events.new
stream = REXML::Parsers::StreamParser.new(xml, first)
stream.add_listener(other)
stream.parse
p [:stream, first.seen, other.seen, stream.entity_expansion_count]
tree = REXML::Parsers::TreeParser.new(xml)
last = Events.new
tree.add_listener(last)
tree.parse
p [:tree, last.seen]
