# targets: RBS::RDocPlugin::Parser#content RBS::RDocPlugin::Parser#content= RBS::RDocPlugin::Parser#parse_attr_decl RBS::RDocPlugin::Parser#parse_class_decl RBS::RDocPlugin::Parser#parse_constant_decl RBS::RDocPlugin::Parser#parse_extend_decl RBS::RDocPlugin::Parser#parse_include_decl RBS::RDocPlugin::Parser#parse_member RBS::RDocPlugin::Parser#parse_method_alias_decl RBS::RDocPlugin::Parser#parse_method_decl RBS::RDocPlugin::Parser#parse_module_decl RBS::RDocPlugin::Parser#scan RBS::RDocPlugin::Parser#top_level RBS::RDocPlugin::Parser#top_level=
require "rdoc"
require "rdoc_plugin/parser"
store=RDoc::Store.new(RDoc::Options.new)
top=store.add_file("example.rbs")
text="module M\nend\nclass Book\n  include M\n  extend M\n  ID: Integer\n  attr_reader name: String\n  def read: () -> String\n  alias fetch read\nend\n"
parser=RBS::RDocPlugin::Parser.new(top,"")
parser.top_level=top
parser.content=text
p [parser.top_level==top,parser.content.size,parser.scan==top]
mod,cls=RBS::Parser.parse_signature(text).last
inc,ext,const,attr,meth,als=cls.members
parser.parse_member(decl:mod,context:top)
parser.parse_module_decl(decl:mod,context:top)
parser.parse_class_decl(decl:cls,context:top)
context=store.find_class_named("Book")
parser.parse_include_decl(decl:inc,context:context)
parser.parse_extend_decl(decl:ext,context:context)
parser.parse_constant_decl(decl:const,context:context)
parser.parse_attr_decl(decl:attr,context:context)
parser.parse_method_decl(decl:meth,context:context)
parser.parse_method_alias_decl(decl:als,context:context)
p [context.name,context.method_list.map(&:name),context.constants.map(&:name)]
