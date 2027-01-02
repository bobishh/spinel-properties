# targets: RDoc::Markup::BlankLine.new RDoc::Markup::Raw#<< RDoc::Markup::Raw#parts RDoc::Markup::Paragraph#text RDoc::Markup::Heading#level RDoc::Markup::Heading#text RDoc::Markup::Heading#label RDoc::Markup::Heading#aref RDoc::Markup::Heading#plain_html RDoc::Markup::Heading.to_html RDoc::Markup::Heading.to_label RDoc::Markup::List#<< RDoc::Markup::Document#<< RDoc::Markup::Document#file= RDoc::Markup::Document#file RDoc::Markup::Document#table_of_contents RDoc::Markup::Document#omit_headings_below RDoc::Markup::Document#merge RDoc::Markup::Document#merged? RDoc::Markup::ToHtml#code_object= RDoc::Markup::ToHtml#start_accepting RDoc::Markup::Heading#accept RDoc::Markup::BlankLine#accept RDoc::Markup::Paragraph#accept RDoc::Markup::ListItem#accept RDoc::Markup::ToHtml#end_accepting RDoc::Markup::ToHtml#accept_heading RDoc::Markup::ToHtml#accept_blank_line RDoc::Markup::ToHtml#accept_paragraph RDoc::Markup::ToHtml#convert_string RDoc::Markup::ToHtml#to_html RDoc::Markup::Document#accept RDoc::Markup::ToHtml#init_regexp_handlings RDoc::Markup::ToHtml#init_link_notation_regexp_handlings RDoc::Markup::ToHtml#init_tags RDoc::Markup::ToTableOfContents.to_toc RDoc::Markup::ToTableOfContents#start_accepting RDoc::Markup::ToTableOfContents#accept_document RDoc::Markup::ToTableOfContents#accept_blank_line RDoc::Markup::ToTableOfContents#accept_heading RDoc::Markup::ToTableOfContents#accept_paragraph RDoc::Markup::ToTableOfContents#suppressed? RDoc::Markup::ToTableOfContents#end_accepting RDoc::Markup::ToTtOnly#start_accepting RDoc::Markup::ToTtOnly#accept_paragraph RDoc::Markup::ToTtOnly#end_accepting RDoc::Markup::ToTtOnly#res RDoc::Markup::ToTtOnly#tt_sections RDoc::Markup::ToRdoc#accept_indented_paragraph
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
heading = m::Heading.new(2,"Red & blue")
para = m::Paragraph.new("Try +code+ with *emphasis*.")
blank = m::BlankLine.new
raw = m::Raw.new
raw << "Note"
p [raw.parts,para.text,heading.level,heading.text,heading.label,heading.aref,heading.plain_html]
p [m::Heading.to_html.class.name,m::Heading.to_label.class.name]
list = m::List.new(:BULLET)
item = m::ListItem.new(nil,para)
list << item
doc = m::Document.new
p doc.empty?
doc << heading
doc << blank
doc << para
doc.file = top
p [doc.file,doc.table_of_contents.map(&:text),doc.omit_headings_below]
book = m::Document.new(doc)
book.merge(m::Document.new(doc))
p [book.merged?,book.parts.size]
html = m::ToHtml.new(options)
html.code_object = klass
html.start_accepting
heading.accept(html)
blank.accept(html)
para.accept(html)
html.accept_list_start(list)
item.accept(html)
html.accept_list_end(list)
p html.end_accepting
html.start_accepting
html.accept_heading(heading)
html.accept_blank_line(blank)
html.accept_paragraph(para)
p [html.end_accepting,html.convert_string("<red>"),html.to_html("red -- blue")]
p doc.accept(html)
other = m::ToHtml.new(options)
other.init_regexp_handlings
other.init_link_notation_regexp_handlings
other.init_tags
p other.convert("a +b+")
toc = m::ToTableOfContents.to_toc
toc.start_accepting
toc.accept_document(doc)
toc.accept_blank_line(blank)
toc.accept_heading(heading)
toc.accept_paragraph(para)
p [toc.suppressed?(heading),toc.end_accepting.map(&:text)]
tt = m::ToTtOnly.new
tt.start_accepting
tt.accept_paragraph(para)
p [tt.end_accepting,tt.res,tt.tt_sections("Try +one+ or +two+")]
text = m::ToRdoc.new
text.start_accepting
text.accept_indented_paragraph(m::IndentedParagraph.new(2,"word"))
p text.end_accepting
