# targets: REXML::Parsers::XPathParser#abbreviate REXML::Parsers::XPathParser#expand REXML::Parsers::XPathParser#namespaces= REXML::Parsers::XPathParser#parse REXML::Parsers::XPathParser#predicate
require "rexml/document"
x = REXML::Parsers::XPathParser.new
x.namespaces = {}
p [:parse, x.parse("a/b"), x.predicate("2")]
p [:paths, x.abbreviate("/a/b"), x.expand("a/b")]
