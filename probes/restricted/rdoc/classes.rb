# targets: RDoc::ClassModule#module? RDoc::NormalModule#module? RDoc::NormalClass#aref_prefix RDoc::NormalModule#aref_prefix RDoc::ClassModule#aref RDoc::ClassModule#name_for_path RDoc::ClassModule#path RDoc::ClassModule#type RDoc::ClassModule#superclass RDoc::ClassModule#super_classes RDoc::NormalClass#ancestors RDoc::ClassModule#ancestors RDoc::ClassModule#each_ancestor RDoc::ClassModule#comment= RDoc::ClassModule#add_comment RDoc::ClassModule#documented? RDoc::ClassModule#document_self_or_methods RDoc::ClassModule#comment_location RDoc::ClassModule#description RDoc::ClassModule#parse RDoc::ClassModule#fully_qualified_nesting_namespaces RDoc::ClassModule#nesting_namespaces RDoc::ClassModule#find_class_named RDoc::ClassModule#search_record RDoc::ClassModule#search_snippet RDoc::ClassModule#name= RDoc::ClassModule#is_alias_for= RDoc::ClassModule#is_alias_for RDoc::ClassModule#add_things RDoc::ClassModule#remove_things RDoc::ClassModule#merge_collections RDoc::ClassModule#merge_sections RDoc::ClassModule#merge RDoc::ClassModule#remove_nodoc_children RDoc::ClassModule#update_aliases RDoc::ClassModule#update_extends RDoc::ClassModule#update_includes RDoc::ClassModule#embed_mixins RDoc::ClassModule#complete RDoc::Context#to_s RDoc::Text#parse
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
p [klass.module?,space.module?,klass.aref_prefix,space.aref_prefix,klass.aref]
p [klass.name_for_path,klass.path,klass.type,klass.superclass,klass.super_classes.map(&:to_s)]
p [klass.direct_ancestors.map(&:to_s),klass.ancestors.map(&:to_s),space.ancestors.map(&:to_s)]
klass.each_ancestor { |ancestor| p ancestor.to_s }
klass.comment = "Square."
klass.add_comment(RDoc::Comment.new("Has four edges.",top),top)
p [klass.documented?,klass.document_self_or_methods,klass.comment_location.size,klass.description,klass.parse(klass.comment_location).parts.size]
p [klass.fully_qualified_nesting_namespaces, klass.nesting_namespaces.map(&:to_s)]
p [space.find_class_named("Square").name,klass.search_record,klass.search_snippet]
alias_class = klass.dup
alias_class.name = "Copy"
alias_class.is_alias_for = klass
p alias_class.is_alias_for.name
item = RDoc::AnyMethod.new("def first","first")
item.record_location(top)
other = RDoc::AnyMethod.new("def last","last")
other.record_location(top)
klass.add_things({top=>[item]}, {top=>[other]}) { |add,method| p [add,method.name] }
klass.remove_things({top=>[item]},[top]) { |add,method| p [add,method.name] }
klass.merge_collections([item],[other],[top]) { |add,method| p [add,method.name] }
fresh = RDoc::NormalClass.new("Square")
fresh.store = store
fresh.parent = space
fresh.record_location(top)
fresh.add_section("Extra")
klass.merge_sections(fresh)
klass.merge(fresh)
klass.remove_nodoc_children
klass.update_aliases
klass.update_extends
klass.update_includes
klass.embed_mixins
klass.complete(:public)
p klass.sections.map(&:title)
ctx = RDoc::Context.new
p [ctx.to_s.include?("Context"),item.parse("A +term+").parts.size]
