# targets: RDoc::ClassModule#aref_prefix RDoc::ClassModule#clear_comment RDoc::ClassModule#comment_location= RDoc::ClassModule#constant_aliases RDoc::ClassModule#constant_aliases= RDoc::ClassModule#superclass= RDoc::ClassModule.from_module RDoc::CodeObject#document_children= RDoc::CodeObject#document_self= RDoc::CodeObject#force_documentation= RDoc::CodeObject#ignore RDoc::CodeObject#ignored? RDoc::CodeObject#metadata RDoc::CodeObject#mixin_from= RDoc::CodeObject#received_nodoc RDoc::CodeObject#start_doc RDoc::CodeObject#stop_doc RDoc::CodeObject#suppress RDoc::CodeObject#suppressed? RDoc::Comment#== RDoc::Comment#normalized? RDoc::Comment#tomdoc? RDoc::Context#add_module_by_normal_module RDoc::Context#each_ancestor RDoc::Context#full_name RDoc::Context#name_for_path RDoc::Context#upgrade_to_class RDoc::CrossReference#seen RDoc::CrossReference#seen= RDoc::Generator::Markup#canonical_url RDoc::Generator::Markup#cvs_url RDoc::Markup::Parser#build_verbatim RDoc::MethodAttr#add_alias RDoc::MethodAttr#aref_prefix RDoc::Require#inspect RDoc::Require#name RDoc::Require#name= RDoc::Require#to_s RDoc::Require#top_level RDoc::Text#language= RDoc::Text#wrap RDoc::TomDoc#build_heading RDoc::TomDoc#build_paragraph RDoc::TomDoc#build_verbatim RDoc::TomDoc#parse_text RDoc::TomDoc#tokenize RDoc::TomDoc#tokens RDoc::TomDoc.add_post_processor RDoc::TomDoc.parse RDoc::TomDoc.signature RDoc::TopLevel#absolute_name= RDoc::TopLevel#add_alias RDoc::TopLevel#add_constant RDoc::TopLevel#add_include RDoc::TopLevel#add_method RDoc::TopLevel#object_class RDoc::TopLevel#relative_name=
require "rubygems"
require "rdoc"
require "rdoc/rdoc"
require "rdoc/tom_doc"
o = RDoc::Options.new
o.canonical_root = "/reference"
store = RDoc::Store.new(o)
top = store.add_file("src.rb")
top.absolute_name = "lib/src.rb"
top.relative_name = "src.rb"
top.add_method(RDoc::AnyMethod.new("def inc","inc"))
top.add_alias(RDoc::Alias.new("alias next inc","inc","next",""))
top.add_constant(RDoc::Constant.new("COUNT","1",""))
top.add_include(RDoc::Include.new("Helpers",""))
p top.object_class.method_list.map(&:name)
context = RDoc::Context.new
p [context.full_name,context.name_for_path,context.each_ancestor { |parent| p parent.name }]
mod = RDoc::NormalModule.new("Numbers")
top.add_module_by_normal_module(mod)
klass = top.upgrade_to_class(mod,RDoc::NormalClass,top)
klass.superclass = "Object"
klass.clear_comment
klass.comment_location = []
klass.constant_aliases = []
p [klass.name,klass.constant_aliases,klass.canonical_url,klass.cvs_url("/src/%s","file.rb")]
p RDoc::ClassModule.from_module(RDoc::NormalClass,RDoc::NormalModule.new("Example")).name
xref = RDoc::CrossReference.new(top)
xref.seen = {"Numbers"=>klass}
p xref.seen.keys
request = RDoc::Require.new("helper","")
request.name = "src"
request.parent = top
request.store = store
p [request.name,request.to_s,request.inspect.include?("src")]
begin
  request.top_level # outcome: no_method_error
rescue NoMethodError => e
  raise unless e.name == :all_files_hash
  p e.name
end
obj = RDoc::CodeObject.new
obj.document_children = false
obj.document_self = nil
obj.force_documentation = true
obj.mixin_from = mod
obj.stop_doc
obj.start_doc
obj.suppress
p [obj.received_nodoc,obj.suppressed?,obj.ignored?,obj.metadata]
obj.ignore
p [obj.ignored?,obj.suppressed?]
begin
  RDoc::ClassModule.new("Abstract").aref_prefix # outcome: not_implemented
rescue NotImplementedError => e
  p e.class
end
member = RDoc::MethodAttr.new("def sample","sample")
begin
  member.aref_prefix # outcome: not_implemented
rescue NotImplementedError => e
  p e.class
end
begin
  member.add_alias(RDoc::Alias.new("alias work sample","sample","work",""),klass) # outcome: not_implemented
rescue NotImplementedError => e
  p e.class
end
tom = RDoc::TomDoc
tom.add_post_processor
text = "Public: Scale a value.\n\nExamples\n\n  scale(3)\n\nReturns a number.\n\nSignature\n\n  scale(n)\n"
doc = tom.parse(text)
comment = RDoc::Comment.new(text)
comment.format = "tomdoc"
p [comment == comment.dup,comment.normalized?,comment.tomdoc?,doc.parts.size,tom.signature(comment)]
parser = tom.new
parser.tokenize(text)
p parser.tokens.size
body = Object.new.extend(RDoc::Text)
body.language = :ruby
p body.wrap("one two three four",8)
