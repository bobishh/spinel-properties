# targets: RDoc::Markup::ToLabel#convert RDoc::Markup::ToLabel#handle_regexp_CROSSREF RDoc::CrossReference#resolve RDoc::CrossReference#resolve_method RDoc::Markup::ToHtmlCrossref#init_link_notation_regexp_handlings RDoc::Markup::ToHtmlCrossref#link RDoc::Markup::ToHtmlCrossref#handle_regexp_CROSSREF RDoc::Markup::ToHtmlCrossref#cross_reference RDoc::Markup::ToHtmlCrossref#convert_flow RDoc::Markup::ToHtmlSnippet#start_accepting RDoc::Markup::ToHtmlSnippet#accept_heading RDoc::Markup::ToHtmlSnippet#accept_paragraph RDoc::Markup::ToHtmlSnippet#add_paragraph RDoc::Markup::ToHtmlSnippet#convert_flow RDoc::Markup::ToHtmlSnippet#handle_regexp_CROSSREF RDoc::Markup::ToHtmlSnippet#convert RDoc::Markup::ToHtmlSnippet#on_tags RDoc::Markup::ToHtmlSnippet#off_tags RDoc::Markup::ToHtmlSnippet#truncate
require "rubygems"
require "rdoc"
require "rdoc/rdoc"
require "rdoc/parser/ruby"
require "rdoc/generator/darkfish"
require "rdoc/generator/markup"
options = RDoc::Options.new
options.quiet = true
store = RDoc::Store.new(options, path: "ri")
top = store.add_file("demo.rb", parser: RDoc::Parser::Ruby)
space = top.add_module(RDoc::NormalModule,"Shapes")
space.record_location(top)
klass = space.add_class(RDoc::NormalClass,"Square")
klass.record_location(top)
m = RDoc::Markup
matcher = m::RegexpHandling.new(0,"Shapes::Square")
label = m::ToLabel.new
p [label.convert("Test +code+"),label.handle_regexp_CROSSREF(matcher)]
finder = RDoc::CrossReference.new(klass)
p [finder.resolve("Shapes","missing").name,finder.resolve_method("#no_method")]
cross = m::ToHtmlCrossref.new(options,"index.html",klass)
cross.init_link_notation_regexp_handlings
p [cross.link("Shapes","label"),cross.handle_regexp_CROSSREF(matcher),cross.cross_reference("Shapes::Square"),cross.convert_flow(["blue"])]
snippet = m::ToHtmlSnippet.new(options,200,12)
snippet.start_accepting
snippet.accept_heading(m::Heading.new(1,"Heading"))
snippet.accept_paragraph(m::Paragraph.new("Intro +item+"))
snippet.add_paragraph
p [snippet.convert_flow(["one"," two"]),snippet.handle_regexp_CROSSREF(matcher),snippet.convert("Text +code+")]
tags=[]
snippet.on_tags(tags,m::AttrChanger.new(2,0))
snippet.off_tags(tags,m::AttrChanger.new(0,2))
p tags
short = m::ToHtmlSnippet.new(options,5,2)
short.start_accepting
p short.truncate("First second third")
