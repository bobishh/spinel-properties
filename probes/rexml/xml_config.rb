# targets: REXML::Security.entity_expansion_limit REXML::Security.entity_expansion_limit= REXML::Security.entity_expansion_text_limit REXML::Security.entity_expansion_text_limit= REXML::Document.entity_expansion_limit= REXML::Document.entity_expansion_text_limit= REXML::Document#entity_expansion_limit= REXML::Document#entity_expansion_text_limit= REXML::Parsers::BaseParser#entity_expansion_limit= REXML::Parsers::BaseParser#entity_expansion_text_limit= REXML::Parsers::StreamParser#entity_expansion_limit= REXML::Parsers::StreamParser#entity_expansion_text_limit=
require "rexml/document"
require "rexml/parsers/streamparser"
require "rexml/streamlistener"
n = REXML::Security.entity_expansion_limit
size = REXML::Security.entity_expansion_text_limit
REXML::Security.entity_expansion_limit = n
REXML::Security.entity_expansion_text_limit = size
REXML::Document.entity_expansion_limit = n
REXML::Document.entity_expansion_text_limit = size
p [:same, REXML::Document.entity_expansion_limit == n, REXML::Document.entity_expansion_text_limit == size]
doc = REXML::Document.new
parser = REXML::Parsers::BaseParser.new("<r/>")
stream = REXML::Parsers::StreamParser.new("<r/>", Object.new.extend(REXML::StreamListener))
[doc, parser, stream].each do |x|
  x.entity_expansion_limit = n
  x.entity_expansion_text_limit = size
end
stream.parse
p [:local, doc.entity_expansion_text_limit == size, parser.pull, stream.entity_expansion_count]
