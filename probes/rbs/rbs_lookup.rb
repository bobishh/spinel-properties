# targets: RBS::Environment#<< RBS::Environment#absolute_type RBS::Environment#absolute_type_name RBS::Environment#add_signature RBS::Environment#append_context RBS::Environment#buffers RBS::Environment#class_alias? RBS::Environment#class_alias_decls RBS::Environment#class_decl? RBS::Environment#class_decls RBS::Environment#class_entry RBS::Environment#constant_decl? RBS::Environment#constant_decls RBS::Environment#constant_entry RBS::Environment#constant_name? RBS::Environment#declarations RBS::Environment#global_decls RBS::Environment#insert_decl RBS::Environment#inspect RBS::Environment#interface_decls RBS::Environment#interface_name? RBS::Environment#module_alias? RBS::Environment#module_class_entry RBS::Environment#module_decl? RBS::Environment#module_entry RBS::Environment#module_name? RBS::Environment#normalize_module_name RBS::Environment#normalize_module_name! RBS::Environment#normalize_module_name? RBS::Environment#normalize_type_name RBS::Environment#normalize_type_name! RBS::Environment#normalize_type_name? RBS::Environment#normalized_class_entry RBS::Environment#normalized_module_class_entry RBS::Environment#normalized_module_entry RBS::Environment#normalized_type_name! RBS::Environment#normalized_type_name? RBS::Environment#resolve_declaration RBS::Environment#resolve_member RBS::Environment#resolve_method_type RBS::Environment#resolve_signature RBS::Environment#resolve_type_names RBS::Environment#resolve_type_params RBS::Environment#resolver_context RBS::Environment#signatures RBS::Environment#type_alias_decls RBS::Environment#type_alias_name? RBS::Environment#type_name? RBS::Environment#unload RBS::Environment#validate_type_params RBS::Environment.from_loader RBS::Environment::ClassEntry#primary RBS::Environment::ContextUtil#calculate_context RBS::Environment::ModuleEntry#primary RBS::Environment::ModuleEntry#self_types RBS::Environment::MultiEntry#compatible_params? RBS::Environment::MultiEntry#decls RBS::Environment::MultiEntry#insert RBS::Environment::MultiEntry#name RBS::Environment::MultiEntry#primary RBS::Environment::MultiEntry#type_params RBS::Environment::MultiEntry#validate_type_params RBS::Environment::MultiEntry::D#context RBS::Environment::MultiEntry::D#decl RBS::Environment::MultiEntry::D#decl= RBS::Environment::MultiEntry::D#outer RBS::Environment::MultiEntry::D#outer= RBS::Environment::MultiEntry::D.[] RBS::Environment::MultiEntry::D.inspect RBS::Environment::MultiEntry::D.keyword_init? RBS::Environment::MultiEntry::D.members RBS::Environment::MultiEntry::D.new RBS::Environment::SingleEntry#context RBS::Environment::SingleEntry#decl RBS::Environment::SingleEntry#name RBS::Environment::SingleEntry#outer RBS::Environment::UseMap#build_map RBS::Environment::UseMap#resolve RBS::Environment::UseMap#resolve? RBS::Environment::UseMap#use_dirs RBS::Environment::UseMap::Table#children RBS::Environment::UseMap::Table#compute_children RBS::Environment::UseMap::Table#known_types RBS::Resolver::TypeNameResolver#aliased_name? RBS::Resolver::TypeNameResolver#aliases RBS::Resolver::TypeNameResolver#all_names RBS::Resolver::TypeNameResolver#cache RBS::Resolver::TypeNameResolver#has_type_name? RBS::Resolver::TypeNameResolver#normalize_namespace RBS::Resolver::TypeNameResolver#resolve RBS::Resolver::TypeNameResolver#resolve_head_namespace RBS::Resolver::TypeNameResolver#resolve_namespace RBS::Resolver::TypeNameResolver#resolve_namespace0 RBS::Resolver::TypeNameResolver#resolve_type_name RBS::Resolver::TypeNameResolver#try_cache RBS::Resolver::TypeNameResolver.build RBS::Resolver::TypeNameResolver.new
require "rbs"
require "json"
input = "class BasicObject\n  def initialize: () -> void\nend\nclass Object < BasicObject\nend\nclass Module < Object\nend\nclass Class < Module\n  def new: (*untyped) -> instance\nend\nclass String\nend\nclass Integer\nend\ninterface _Read[A]\n  def read: () -> A\nend\nmodule Marker\n  def tag: () -> String\nend\nclass Box[A] < Object\n  include Marker\n  @value: A\n  # Returns an element\n  %a{reader}\n  def get: () -> A\n  alias item get\n  attr_reader size: Integer\n  def self.empty: () -> bool\nend\ntype maybe[A] = A?\ntype count = Integer\nVALUE: String\n$note: String\nclass Crate = Box\nmodule Mark = Marker\n"
buf, dirs, decls = RBS::Parser.parse_signature(input)
env = RBS::Environment.new
env.add_signature(buffer: buf, directives: dirs, decls: decls)
env = env.resolve_type_names
def id(name)
  RBS::TypeName.parse(name).absolute!
end
box = id("Box")
iface = id("_Read")
marker = id("Marker")
builder = RBS::DefinitionBuilder.new(env: env)
p [:index, env.inspect, env.buffers.size, env.signatures.size, env.declarations.size]
p [:kinds, env.class_decls.size, env.class_alias_decls.size, env.constant_decls.size, env.global_decls.keys, env.interface_decls.size, env.type_alias_decls.size]
[box, marker, iface, id("maybe"), id("VALUE"), id("Crate"), id("Mark"), id("Missing")].each do |k|
  p [:flags, k.to_s, env.type_name?(k), env.class_decl?(k), env.module_decl?(k), env.module_name?(k), env.type_alias_name?(k), env.interface_name?(k), env.constant_name?(k), env.constant_decl?(k), env.class_alias?(k), env.module_alias?(k)]
  p [:entry, env.class_entry(k).class, env.module_entry(k).class, env.module_class_entry(k).class, env.constant_entry(k).class]
  next unless k.class?
  p [:normalized, env.normalize_type_name?(k)&.to_s, env.normalize_type_name(k)&.to_s, env.normalized_type_name?(k), env.normalize_module_name?(k)&.to_s, env.normalize_module_name(k)&.to_s]
end
alias_name = id("Crate")
p [:aliases, env.normalize_type_name!(alias_name).to_s, env.normalized_type_name!(box).to_s, env.normalize_module_name!(alias_name).to_s]
p [:resolved, env.normalized_class_entry(alias_name).name.to_s, env.normalized_module_entry(id("Mark")).name.to_s, env.normalized_module_class_entry(alias_name).name.to_s]
entry = env.class_entry(box)
mod = env.module_entry(marker)
single = env.interface_decls[iface]
p [:primary, entry.primary.decl.name.to_s, mod.primary.decl.name.to_s, mod.self_types.size, entry.decls.size, entry.type_params.map(&:name), entry.name.to_s]
p [:single, single.name.to_s, single.decl.class, single.outer.size, single.context&.last.to_s]
p [:contexts, entry.primary.context.last.to_s, entry.primary.calculate_context([entry.primary.decl]).last.to_s]
p [:valid, env.validate_type_params.size, entry.validate_type_params.class, entry.compatible_params?(entry.type_params, entry.type_params)]
test = RBS::Environment::MultiEntry.new(name: box)
test.insert(decl: entry.primary.decl, outer: [])
begin
  p [:abstract, test.primary.class]
rescue RuntimeError => e
  p [:abstract, e.class]
end
data = RBS::Environment::MultiEntry::D.new(decl: entry.primary.decl, outer: [])
record = RBS::Environment::MultiEntry::D[decl: mod.primary.decl, outer: []]
p [:record, RBS::Environment::MultiEntry::D.members, RBS::Environment::MultiEntry::D.inspect, RBS::Environment::MultiEntry::D.keyword_init?, data.decl.class, data.outer.size]
record.decl = data.decl
record.outer = [mod.primary.decl]
p [:nested, record.context.last.to_s]
other = RBS::Environment.new
other << decls.first
other.insert_decl(decls[1], outer: [], namespace: RBS::Namespace.root)
p [:unload, other.class_decls.size, env.unload([buf]).declarations.size]
table = RBS::Environment::UseMap::Table.new
table.known_types.merge([box, id("Util::Name")])
table.compute_children
map = RBS::Environment::UseMap.new(table: table)
uses = RBS::Parser.parse_signature("use Box as Unit, Util::*")[1].first
uses.clauses.each { |c| map.build_map(c) }
p [:uses, table.children.size, map.use_dirs.length, map.resolve(RBS::TypeName.parse("Unit")).to_s, map.resolve?(RBS::TypeName.parse("Name")).to_s]
r = RBS::Resolver::TypeNameResolver.build(env)
p [:known, r.all_names.size, r.aliases.size, r.has_type_name?(box).to_s, r.aliased_name?(alias_name).to_s, RBS::Resolver::TypeNameResolver.new(env).all_names.size]
p [:resolve, r.resolve(alias_name, context: nil).to_s, r.resolve_namespace(alias_name, context: nil).to_s, r.resolve_type_name(:Box, nil).to_s, r.resolve_head_namespace(:Box, nil).to_s]
p [:namespace, r.resolve_namespace0(alias_name, nil, Set.new).to_s, r.normalize_namespace(alias_name, box, nil, Set.new).to_s, r.cache.size, r.try_cache([box, nil]) { box }.to_s]
klass = entry.primary.decl
context = env.resolver_context(klass)
p [:context, context.last.to_s, env.append_context(nil, klass).last.to_s]
method = klass.members.find { |m| m.is_a?(RBS::AST::Members::MethodDefinition) }
p [:resolution, env.resolve_member(r, map, method, context: context).name, env.resolve_method_type(r, map, method.overloads.first.method_type, context: context).to_s]
p [:declaration, env.resolve_declaration(r, map, klass, outer: [], prefix: RBS::Namespace.root).name.to_s, env.resolve_type_params(r, map, klass.type_params, context: context).size]
p [:signature, env.resolve_signature(r, table, dirs, decls).last.size, env.absolute_type(r, map, RBS::Parser.parse_type("String"), context: context).to_s, env.absolute_type_name(r, map, box, context: context).to_s]
