# targets: RSS::RDF::Bag#setup_maker RSS::RDF::Seq#setup_maker RSS::RootElementMixin#output_encoding=
require "rss"
f = RSS::Rss.new("2.0")
f.output_encoding = "UTF-8"
p [:encoding, f.output_encoding]
[RSS::RDF::Bag.new, RSS::RDF::Seq.new].each do |list|
  target = []
  list.setup_maker(target)
  p [:empty, target]
  list.lis << RSS::RDF::Li.new("urn:a")
  list.lis << RSS::RDF::Li.new("urn:a")
  list.setup_maker(target)
  p [:copy, target]
end
