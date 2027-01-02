# targets: REXML::Document.parse_stream REXML::Document#entity_expansion_text_limit REXML::Document#record_entity_expansion REXML::Document.entity_expansion_limit REXML::Document.entity_expansion_text_limit
require "rexml/document"
require "rexml/streamlistener"
class Sink
  include REXML::StreamListener
  def tag_start(name, attrs)
    p [:tag, name, attrs]
  end
end
REXML::Document.parse_stream("<r><a k='1'/></r>", Sink.new)
d = REXML::Document.new
p [:before, d.entity_expansion_count, d.entity_expansion_text_limit == REXML::Document.entity_expansion_text_limit, REXML::Document.entity_expansion_limit.positive?]
d.record_entity_expansion
p [:after, d.entity_expansion_count]
