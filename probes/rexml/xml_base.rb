# targets: REXML::Parsers::BaseParser#add_listener REXML::Parsers::BaseParser#empty? REXML::Parsers::BaseParser#entity REXML::Parsers::BaseParser#entity_expansion_count REXML::Parsers::BaseParser#has_next? REXML::Parsers::BaseParser#normalize REXML::Parsers::BaseParser#peek REXML::Parsers::BaseParser#position REXML::Parsers::BaseParser#pull REXML::Parsers::BaseParser#reset REXML::Parsers::BaseParser#source REXML::Parsers::BaseParser#stream= REXML::Parsers::BaseParser#unnormalize REXML::Parsers::BaseParser#unshift
require "rexml/document"
class Events
  attr_reader :seen
  def initialize
    @seen = []
  end
  def receive(event)
    @seen << event.first
  end
end
parser = REXML::Parsers::BaseParser.new("<r>x</r>")
listener = Events.new
parser.add_listener(listener)
p [:start, parser.has_next?, parser.source.class, parser.peek, parser.position]
item = parser.pull
parser.unshift(item)
p [:again, parser.pull, parser.pull, parser.pull, parser.pull, parser.empty?, listener.seen]
p [:escape, parser.normalize(+"a & b"), parser.unnormalize(+"a&amp;b"), parser.entity("missing", {}), parser.entity_expansion_count]
parser.stream = "<new/>"
parser.reset
p [:reset, parser.pull]
