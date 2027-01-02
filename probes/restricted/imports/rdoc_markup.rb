# targets: RDoc::Markup#add_html RDoc::Markup#add_regexp_handling RDoc::Markup#add_word_pair RDoc::Markup#attribute_manager RDoc::Markup#convert RDoc::Markup.parse
require "rubygems"
require "rdoc"
require "rdoc/markup"
markup = RDoc::Markup.new
markup.add_word_pair("~", "~", :EM)
markup.add_html("em", :EM)
markup.add_regexp_handling(/XYZ/, :CUSTOM)
p [markup.attribute_manager.class, RDoc::Markup.parse("").parts]
formatter = RDoc::Markup::ToHtml.new(RDoc::Options.new, markup)
p markup.convert("= Heading\n\n~example~ <em>item</em>", formatter)
