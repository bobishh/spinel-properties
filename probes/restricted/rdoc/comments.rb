# targets: RDoc::Context#add_module RDoc::Context#record_location RDoc::Context#add_class RDoc::CodeObject#store= RDoc::CodeObject#initialize_visibility RDoc::CodeObject#full_name= RDoc::CodeObject#line= RDoc::Context#add_section RDoc::CodeObject#section= RDoc::CodeObject#comment= RDoc::CodeObject#comment RDoc::CodeObject#line RDoc::CodeObject#section RDoc::Context::Section#title RDoc::CodeObject#parent RDoc::CodeObject#parent_name RDoc::CodeObject#file RDoc::CodeObject#file_name RDoc::CodeObject#store RDoc::CodeObject#options RDoc::CodeObject#documented? RDoc::CodeObject#display? RDoc::CodeObject#document_children RDoc::CodeObject#document_self RDoc::CodeObject#done_documenting RDoc::CodeObject#force_documentation RDoc::CodeObject#mixin_from RDoc::CodeObject#done_documenting= RDoc::Comment#location= RDoc::Comment#line= RDoc::Comment#format= RDoc::Comment#text RDoc::Comment#to_s RDoc::Comment#empty? RDoc::Comment#location RDoc::Comment#line RDoc::Comment#file RDoc::Comment#format RDoc::Comment#inspect RDoc::Context::Section#add_comment RDoc::Context::Section#aref RDoc::Context::Section#comment RDoc::Context::Section#extract_comment RDoc::Context::Section#hash RDoc::Context::Section#marshal_dump RDoc::Context::Section#marshal_load RDoc::Context::Section#== RDoc::Context::Section#remove_comment RDoc::Markup::Document#empty? RDoc::Comment#text= RDoc::Comment#normalized= RDoc::Comment#remove_private RDoc::Comment#normalize RDoc::Comment#encode! RDoc::Comment#parse RDoc::Comment#document= RDoc::Comment.from_document RDoc::Comment.parse RDoc::Comment#extract_call_seq RDoc::Text.encode_fallback RDoc::Text.expand_tabs RDoc::Text#flush_left RDoc::Text#normalize_comment RDoc::Text#strip_hashes RDoc::Text#strip_stars RDoc::Text#strip_newlines RDoc::Text#to_html RDoc::Text#language RDoc::Text#markup RDoc::Text#snippet
require "rubygems"
require "rdoc"
require "rdoc/rdoc"
require "rdoc/parser/ruby"
require "rdoc/generator/darkfish"
require "rdoc/generator/markup"
options = RDoc::Options.new
options.quiet = true
store = RDoc::Store.new(options)
top = store.add_file("demo.rb", parser: RDoc::Parser::Ruby)
space = top.add_module(RDoc::NormalModule,"Shapes")
space.record_location(top)
klass = space.add_class(RDoc::NormalClass,"Square")
klass.record_location(top)
obj = RDoc::CodeObject.new
obj.store = store
obj.initialize_visibility
obj.full_name = "Point"
obj.parent = klass
obj.line = 10
obj.record_location(top)
obj.section = klass.add_section("Coordinates")
obj.comment = "Point"
p [obj.comment.to_s,obj.line,obj.section.title,obj.parent.name,obj.parent_name,obj.file.name,obj.file_name,obj.store.equal?(store),obj.options.equal?(options)]
p [obj.documented?,obj.display?,obj.document_children,obj.document_self,obj.done_documenting,obj.force_documentation,obj.mixin_from]
obj.done_documenting = true
p [obj.done_documenting, obj.display?]
note = RDoc::Comment.new("# :section: Basics\n# Measure area.\n",top)
note.location = top
note.line = 2
note.format = "rdoc"
p [note.text,note.to_s,note.empty?,note.location.name,note.line,note.file,note.format,note.inspect.include?("Measure")]
part = RDoc::Context::Section.new(klass,"Metrics",nil)
part.add_comment(note)
p [part.title,part.aref,part.comment.to_s.include?("Measure"),part.extract_comment(nil).empty?,part.hash.is_a?(Integer)]
data = part.marshal_dump
copy = RDoc::Context::Section.allocate
copy.marshal_load(data)
p [copy.title,copy == part]
part.remove_comment(note)
p part.parse.empty?
note.text = "# Heading\n#--\n# secret\n#++\n# Body"
note.normalized = false
note.remove_private
note.normalize
note.encode!(Encoding::UTF_8)
p [note.text,note.parse.parts.size]
doc = note.parse
note.document = doc
p RDoc::Comment.from_document(doc).parse.parts.size
p RDoc::Comment.parse("# Intro\n# :nodoc:\n", "demo.rb", 1, :ruby)
seq = RDoc::Comment.new("call-seq:\n  area(x) -> number\n\nBody",top)
p seq.extract_call_seq
p RDoc::Text.encode_fallback("é",Encoding::US_ASCII,"?")
p RDoc::Text.expand_tabs("a\tb\n")
p [klass.flush_left("  a\n   b"),klass.normalize_comment("# Example"), klass.strip_hashes("# foo"),klass.strip_stars("/* one */"),klass.strip_newlines("\nhello\n")]
p [klass.to_html("x -- y"),klass.language,klass.markup("Text +code+"),klass.snippet("A *long* sentence",6)]
