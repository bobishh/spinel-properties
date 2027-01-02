# targets: RDoc::TopLevel#absolute_name RDoc::TopLevel#relative_name RDoc::TopLevel#base_name RDoc::TopLevel#full_name RDoc::TopLevel#text? RDoc::TopLevel#== RDoc::TopLevel#parser RDoc::TopLevel#parser= RDoc::TopLevel#add_to_classes_or_modules RDoc::TopLevel#classes_or_modules RDoc::TopLevel#find_module_named RDoc::TopLevel#find_class_or_module RDoc::TopLevel#find_local_symbol RDoc::TopLevel#http_url RDoc::TopLevel#page_name RDoc::TopLevel#path RDoc::TopLevel#search_record RDoc::TopLevel#search_snippet RDoc::Context#top_level RDoc::Context#<=> RDoc::Context#child_name RDoc::Context#http_url RDoc::Store#options RDoc::Store#cache RDoc::Store#cache_path RDoc::Store#unmatched_constant_alias RDoc::Store#find_class_or_module RDoc::Store#classes_hash RDoc::Store#find_unique RDoc::Store#modules_hash RDoc::Context#modules_hash RDoc::Context#add_class_or_module RDoc::Context#classes_hash RDoc::Context#find_enclosing_module_named RDoc::Context#find_module_named RDoc::Context#find_symbol_module RDoc::Context#find_symbol RDoc::Context#add_require RDoc::Context#add_to RDoc::Mixin#store= RDoc::Context#add_include RDoc::Context#add_extend RDoc::Context#add RDoc::Mixin#== RDoc::Mixin#module RDoc::Context#extends RDoc::Context#set_current_section RDoc::Context#add_attribute RDoc::Context#add_constant RDoc::Context#set_constant_visibility_for RDoc::Context#constants RDoc::Constant#visibility RDoc::Context#add_method RDoc::Context#add_alias RDoc::Context#resolve_aliases RDoc::Alias#new_name RDoc::Alias#old_name RDoc::Alias#singleton RDoc::Alias#text RDoc::Context#aliases RDoc::Context#find_method RDoc::Context#find_local_symbol RDoc::Context#find_external_alias_named RDoc::Context#set_visibility_for RDoc::Context#current_line_visibility= RDoc::Context#ongoing_visibility= RDoc::Context#visibility= RDoc::Context#visibility RDoc::Context#instance_methods RDoc::Context#class_method_list RDoc::Context#each_method RDoc::MethodAttr#visibility RDoc::Context#methods_matching RDoc::Context#methods_by_type RDoc::Context#each_section RDoc::Context#sections RDoc::Context#section_contents RDoc::Context#sort_sections RDoc::Context#remove_from_documentation? RDoc::Context#remove_invisible_in RDoc::Context#remove_invisible RDoc::Context#add_module_alias RDoc::Store#update_parser_of_file RDoc::Store#page RDoc::Store#fix_basic_object_inheritance RDoc::Store#resolve_c_superclasses RDoc::Store#remove_nodoc RDoc::Store#complete RDoc::Context#initialize_methods_etc RDoc::Context#params= RDoc::Context#block_params=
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
p [top.absolute_name, top.relative_name, top.base_name, top.full_name, top.text?, top == top, top.parser.name]
top.parser = RDoc::Parser::Ruby
top.add_to_classes_or_modules(space)
top.add_to_classes_or_modules(klass)
p top.classes_or_modules.map(&:full_name).uniq
p [top.find_module_named("Shapes")&.name, top.find_class_or_module("Shapes::Square")&.name, top.find_local_symbol("Shapes")&.name]
p [top.http_url, top.page_name, top.path, top.search_record, top.search_snippet]
p [klass.top_level.full_name, klass <=> space, klass.child_name("Corner"), klass.http_url, klass.to_s]
p [store.options.equal?(options), store.cache.keys.sort, store.cache_path, store.unmatched_constant_alias.empty?]
p [store.find_class_or_module("Shapes") == space, store.find_unique(store.classes_hash).size, store.modules_hash.keys]
nested = RDoc::NormalModule.new("Corners")
klass.add_class_or_module(nested,klass.modules_hash,store.modules_hash)
nested.record_location(top)
p [klass.classes_hash.keys, klass.modules_hash.keys, klass.find_enclosing_module_named("Shapes")&.name,klass.find_module_named("Corners")&.name]
p [klass.find_module_named("Missing"), klass.find_symbol_module("Corners")&.name, klass.find_symbol("Corners")&.name]
klass.add_require(RDoc::Require.new("set",""))
extra = RDoc::NormalModule.new("Depth")
klass.add_to([],extra)
p extra.parent == klass
mix = RDoc::Include.new("Corners","")
mix.store = store
klass.add_include(mix)
ext = RDoc::Extend.new("Corners","")
klass.add_extend(ext)
klass.add(RDoc::Include, "External","")
p [mix == ext, mix.module.to_s, klass.extends.map(&:name)]
section = klass.add_section("Area")
klass.set_current_section("Area", RDoc::Comment.new("Measure",top))
field = RDoc::Attr.new("attr_reader :size","size","R","Side")
field.record_location(top)
klass.add_attribute(field)
constant = RDoc::Constant.new("SIDES","4","Edge count")
constant.record_location(top)
klass.add_constant(constant)
klass.set_constant_visibility_for(["SIDES"],:private)
p [klass.constants.map(&:name),constant.visibility]
klass.set_constant_visibility_for(["SIDES"],:public)
fn = RDoc::AnyMethod.new("def area","area")
fn.record_location(top)
klass.add_method(fn)
other = RDoc::Alias.new("alias volume area","area","volume","")
other.record_location(top)
klass.add_alias(other)
klass.resolve_aliases(fn)
p [other.new_name,other.old_name,other.singleton,other.text,klass.aliases.size]
p [klass.find_method("volume",false)&.name, klass.find_local_symbol("SIDES")&.name, klass.find_external_alias_named("unknown")]
klass.set_visibility_for(["volume"],:protected)
klass.current_line_visibility = :public
klass.ongoing_visibility = :public
klass.visibility = :public
p [klass.visibility,klass.instance_methods.map(&:name),klass.class_method_list.size]
klass.each_method { |method| p [method.name,method.visibility] }
klass.methods_matching(["area","size"]) { |member| p member.name }
p klass.methods_by_type.transform_values { |vis| vis.transform_values(&:size) }
klass.each_section { |item,*| p item.title }
p [klass.sections.map(&:title),klass.section_contents.size,klass.sort_sections.map(&:title)]
p klass.remove_from_documentation?
klass.remove_invisible_in(klass.attributes,:public)
klass.remove_invisible(:public)
p klass.instance_methods.map(&:name)
copy = RDoc::Constant.new("SquareCopy","Square","")
space.add_module_alias(klass,"Square",copy,top)
p store.classes_hash.keys.sort
store.update_parser_of_file(top.absolute_name, top.parser)
p store.page("unknown")
store.fix_basic_object_inheritance
store.resolve_c_superclasses
store.remove_nodoc(store.classes_hash)
store.complete(:public)
p store.all_classes.map(&:name)
scratch = RDoc::Context.new
scratch.initialize_methods_etc
scratch.params = "(x)"
scratch.block_params = "value"
p scratch.method_list.size
