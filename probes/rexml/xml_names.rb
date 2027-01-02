# targets: REXML::Namespace#expanded_name REXML::Namespace#fully_expanded_name REXML::Namespace#has_name? REXML::Namespace#local_name REXML::Namespace#name REXML::Namespace#name= REXML::Namespace#prefix REXML::Namespace#prefix=
require "rexml/document"
e = REXML::Element.new("p:node")
e.add_namespace("p", "urn:local")
p [:name, e.name, e.prefix, e.local_name, e.expanded_name, e.fully_expanded_name]
p [:match, e.has_name?("node", "urn:local"), e.has_name?("other")]
e.name = "other"
e.prefix = "x"
p [:changed, e.name, e.prefix, e.expanded_name]
