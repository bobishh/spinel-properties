# targets: JSON::GeneratorError#detailed_message JSON::GeneratorError#invalid_object JSON::ParserError#column JSON::ParserError#line
require "json"
e=JSON::GeneratorError.new("bad object",[7])
p [e.invalid_object,e.detailed_message(highlight:false)]
begin
 JSON.parse("[1,\n ?]")
rescue JSON::ParserError => e
 p [e.line,e.column]
end
