# targets: REXML::XPath.each REXML::XPath.first REXML::XPath.match REXML::XPathNode#context REXML::XPathNode#position REXML::XPathNode#raw_node REXML::XPathParser#[]= REXML::XPathParser#first REXML::XPathParser#get_first REXML::XPathParser#match REXML::XPathParser#namespaces= REXML::XPathParser#parse REXML::XPathParser#predicate REXML::XPathParser#variables=
require "rexml/document"
root = REXML::Document.new("<r><a>1</a><a>2</a></r>").root
seen = []
REXML::XPath.each(root, "a") { |e| seen << e.text }
p [:select, seen, REXML::XPath.first(root, "missing"), REXML::XPath.match(root,"a[2]").map(&:text)]
n = REXML::XPathNode.new(root, position: 1)
p [:node, n.position, n.context, n.raw_node == root]
x = REXML::XPathParser.new
x.variables = {}
x.namespaces = {}
x["n"] = 2
p [:match, x.parse("a[$n]", root).map(&:text), x.predicate("a", root).map(&:text)]
tokens = REXML::Parsers::XPathParser.new.parse("a")
p [:tokens, x.match(tokens.dup, root).map(&:text)]
begin
  p [:first, x.first(tokens.dup, root)]
rescue NameError => e
  p [:first, e.class]
end
begin
  p [:path, x.get_first("a", root)]
rescue NameError => e
  p [:path, e.class]
end
