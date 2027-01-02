# targets: RDoc::MethodAttr#initialize_visibility RDoc::AnyMethod#store= RDoc::MethodAttr#singleton= RDoc::MethodAttr#params= RDoc::MethodAttr#block_params= RDoc::MethodAttr#visibility= RDoc::AnyMethod#calls_super= RDoc::AnyMethod#c_function= RDoc::MethodAttr#params RDoc::MethodAttr#block_params RDoc::MethodAttr#singleton RDoc::MethodAttr#type RDoc::AnyMethod#calls_super RDoc::AnyMethod#has_call_seq? RDoc::AnyMethod#param_seq RDoc::AnyMethod#call_seq= RDoc::AnyMethod#call_seq RDoc::AnyMethod#section_title RDoc::AnyMethod#skip_description? RDoc::AnyMethod#superclass_method RDoc::MethodAttr#<=> RDoc::MethodAttr#name_ord_range RDoc::MethodAttr#name_prefix RDoc::MethodAttr#parent_name RDoc::MethodAttr#pretty_name RDoc::MethodAttr#full_name RDoc::AnyMethod#aref_prefix RDoc::MethodAttr#aref RDoc::MethodAttr#html_name RDoc::MethodAttr#path RDoc::Generator::Markup#description RDoc::Generator::Markup#formatter RDoc::Generator::Markup#as_href RDoc::Generator::Markup#aref_to RDoc::MethodAttr#find_method_or_attribute RDoc::MethodAttr#find_see RDoc::MethodAttr#see RDoc::MethodAttr#documented? RDoc::MethodAttr#search_record RDoc::MethodAttr#search_snippet RDoc::AnyMethod#is_alias_for RDoc::MethodAttr#aliases RDoc::AnyMethod#add_alias RDoc::TokenStream#start_collecting_tokens RDoc::TokenStream#add_token RDoc::MethodAttr#markup_code RDoc::TokenStream#token_stream RDoc::TokenStream.to_html RDoc::TokenStream#pop_token RDoc::MethodAttr#add_line_numbers RDoc::MethodAttr#store= RDoc::Attr#aref_prefix RDoc::Attr#rw RDoc::MethodAttr#is_alias_for RDoc::Attr#rw= RDoc::MethodAttr#is_alias_for= RDoc::Constant#store= RDoc::Constant#<=> RDoc::Constant#value RDoc::Constant#full_name RDoc::Constant#documented? RDoc::Constant#is_alias_for RDoc::Constant#value= RDoc::Constant#visibility= RDoc::Constant#is_alias_for= RDoc::Stats#begin_adding RDoc::Stats#add_file RDoc::Stats#add_module RDoc::Stats#add_class RDoc::Stats#add_method RDoc::Stats#add_attribute RDoc::Stats#add_alias RDoc::Stats#add_constant RDoc::Stats#done_adding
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
fn = RDoc::AnyMethod.new("def area(side)", "area")
fn.initialize_visibility
fn.record_location(top)
fn.store = store
fn.singleton = false
fn.params = "(side)"
fn.block_params = "result"
fn.visibility = :public
fn.comment = "Returns the square of +side+."
fn.calls_super = false
fn.c_function = "square_area"
klass.add_method(fn)
p [fn.params,fn.block_params,fn.singleton,fn.type,fn.visibility,fn.calls_super,fn.has_call_seq?,fn.param_seq]
fn.call_seq = "area(side) -> Integer"
p [fn.call_seq,fn.has_call_seq?,fn.param_seq,fn.section_title,fn.skip_description?,fn.superclass_method]
p [fn <=> fn,fn.name_ord_range,fn.name_prefix,fn.parent_name,fn.pretty_name,fn.full_name]
p [fn.aref_prefix,fn.aref,fn.html_name,fn.path,fn.description,fn.formatter.class.name,fn.as_href("api/index.html"),fn.aref_to("index.html")]
p [fn.find_method_or_attribute("unknown"),fn.find_see,fn.see,fn.documented?,fn.search_record,fn.search_snippet]
p [fn.is_alias_for,fn.aliases.size]
link = RDoc::Alias.new("alias surface area","area","surface","")
link.record_location(top)
fn.add_alias(link,klass)
p fn.aliases.map(&:name)
fn.start_collecting_tokens(:ruby)
fn.add_token({kind: :on_kw, text: "def"})
fn.add_token({kind: :on_sp, text: " "})
fn.add_token({kind: :on_ident, text: "area"})
p [fn.markup_code,RDoc::TokenStream.to_html(fn.token_stream),fn.pop_token[:text]]
p fn.add_line_numbers(+"# File demo.rb, line 2\ndef area\nend")
attr = RDoc::Attr.new("attr_reader :side","side","R","Length")
attr.store = store
attr.record_location(top)
klass.add_attribute(attr)
p [attr.aref_prefix,attr.rw,attr.is_alias_for]
attr.rw = "RW"
attr.is_alias_for = fn
p [attr.rw,attr.is_alias_for.name]
constant = RDoc::Constant.new("UNIT","1","Default")
constant.store = store
constant.record_location(top)
klass.add_constant(constant)
p [constant <=> constant,constant.value,constant.full_name,constant.documented?,constant.is_alias_for]
constant.value = "2"
constant.visibility = :private
constant.is_alias_for = space
p [constant.value,constant.visibility,constant.is_alias_for.full_name]
stats = RDoc::Stats.new(store,1,0)
stats.begin_adding
stats.add_file("demo.rb")
stats.add_module(space)
stats.add_class(klass)
stats.add_method(fn)
stats.add_attribute(attr)
stats.add_alias(link)
stats.add_constant(constant)
stats.done_adding
p stats.files_so_far
