# targets: REXML::Parsers::XPathParser#preciate_to_string REXML::Parsers::XPathParser#predicate_to_path REXML::Parent#[] REXML::Functions.singleton_method_added
require "rexml/document"
x = REXML::Parsers::XPathParser.new
p [:paths, x.predicate_to_path([:literal, 1]), x.preciate_to_string([:literal, "a"])]
r = REXML::Parent.new
r.add(REXML::Element.new("a"))
p [:index, r[0].name, r[1], r[-1].name]
p [:existing, REXML::Functions.singleton_method_added(:count), REXML::Functions.send(:count, [1,2])]
