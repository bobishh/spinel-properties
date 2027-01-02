# targets: RSS::XML::Element#<< RSS::XML::Element#== RSS::XML::Element#[] RSS::XML::Element#[]= RSS::XML::Element#attributes RSS::XML::Element#children RSS::XML::Element#each RSS::XML::Element#full_name RSS::XML::Element#name RSS::XML::Element#prefix RSS::XML::Element#to_s RSS::XML::Element#uri
require "rss"
e = RSS::XML::Element.new("root", "p", "urn:example", {}, [])
copy = RSS::XML::Element.new("root", "p", "urn:example", {}, [])
p [:initial, e == copy, e.name, e.prefix, e.uri, e.full_name, e["k"]]
e["k"] = "<&"
e << "x & y"
children = []
e.each { |item| children << item }
p [:added, e["k"], e.attributes, e.children, children, e == copy, e.to_s]
