# targets: RSS::Maker::XMLStyleSheets#<< RSS::Maker::XMLStyleSheets#[] RSS::Maker::XMLStyleSheets#[]= RSS::Maker::XMLStyleSheets#clear RSS::Maker::XMLStyleSheets#each RSS::Maker::XMLStyleSheets#empty? RSS::Maker::XMLStyleSheets#first RSS::Maker::XMLStyleSheets#last RSS::Maker::XMLStyleSheets#new_child RSS::Maker::XMLStyleSheets#new_xml_stylesheet RSS::Maker::XMLStyleSheets#pop RSS::Maker::XMLStyleSheets#push RSS::Maker::XMLStyleSheets#replace RSS::Maker::XMLStyleSheets#shift RSS::Maker::XMLStyleSheets#size RSS::Maker::XMLStyleSheets#to_feed RSS::Maker::XMLStyleSheets#unshift
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::XMLStyleSheets.new(maker)
p [:empty, x.empty?, x.size, x.first, x.last, x[3], x.pop, x.shift]
a = x.new_child
b = x.new_xml_stylesheet
p [:children, a.class, b.class, x.size, x.first.equal?(a), x.last.equal?(b)]
x[0] = b
x << a
x.unshift(a)
x.push(b)
seen = []
x.each { |item| seen << item.equal?(a) }
p [:order, seen, x[-1].equal?(b), x.pop.equal?(b), x.shift.equal?(a)]
x.replace([b, a])
p [:replace, x.size, x.first.equal?(b), x.last.equal?(a)]
x.clear
p [:cleared, x.empty?, x.size]
p [:transfer, RSS::Maker::XMLStyleSheets.instance_method(:to_feed).bind(x).call(nil, nil).size]
