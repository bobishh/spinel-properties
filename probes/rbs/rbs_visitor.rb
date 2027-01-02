# targets: RBS::AST::Visitor#visit RBS::AST::Visitor#visit_all RBS::AST::Visitor#visit_declaration_class RBS::AST::Visitor#visit_declaration_constant RBS::AST::Visitor#visit_declaration_global RBS::AST::Visitor#visit_declaration_interface RBS::AST::Visitor#visit_declaration_module RBS::AST::Visitor#visit_declaration_type_alias RBS::AST::Visitor#visit_member_alias RBS::AST::Visitor#visit_member_attr_accessor RBS::AST::Visitor#visit_member_attr_reader RBS::AST::Visitor#visit_member_attr_writer RBS::AST::Visitor#visit_member_class_instance_variable RBS::AST::Visitor#visit_member_class_variable RBS::AST::Visitor#visit_member_extend RBS::AST::Visitor#visit_member_include RBS::AST::Visitor#visit_member_instance_variable RBS::AST::Visitor#visit_member_method_definition RBS::AST::Visitor#visit_member_prepend RBS::AST::Visitor#visit_member_private RBS::AST::Visitor#visit_member_public
require "rbs"
require "json"
input = "# resolve-type-names: true\nuse Util::Entry as Item, Support::*\n\n# A typed box\n%a{demo class}\nclass Box[A] < Base[String]\n  include Read[A]\n  extend Build\n  prepend Label\n  @value: A\n  @@count: Integer\n  self.@name: String\n  attr_reader name: String\n  attr_writer value: A\n  attr_accessor size: Integer\n  public\n  # Compare\n  %a{checked}\n  def same?: (A other) -> bool\n  alias equal? same?\n  private\n  class Nested\n  end\nend\n\nmodule Read[T] : _View[T]\n  def get: () -> T\nend\ninterface _View[out T]\n  def get: () -> T\nend\ntype maybe[A] = A?\nVALUE: Integer\n$debug: bool\nclass Crate = Box\nmodule Look = Read\n"
buf, dirs, decls = RBS::Parser.parse_signature(input)
members = decls.first.members

visitor = RBS::AST::Visitor.new
p [:all, visitor.visit_all(decls).size]
p [:class, visitor.visit(decls.first).size]
p [:class, visitor.visit_declaration_class(decls[0])&.size]
p [:module, visitor.visit_declaration_module(decls[1])&.size]
p [:interface, visitor.visit_declaration_interface(decls[2])&.size]
p [:type_alias, visitor.visit_declaration_type_alias(decls[3])&.size]
p [:constant, visitor.visit_declaration_constant(decls[4])&.size]
p [:global, visitor.visit_declaration_global(decls[5])&.size]
p [:include, visitor.visit_member_include(members[0])]
p [:extend, visitor.visit_member_extend(members[1])]
p [:prepend, visitor.visit_member_prepend(members[2])]
p [:instance_variable, visitor.visit_member_instance_variable(members[3])]
p [:class_variable, visitor.visit_member_class_variable(members[4])]
p [:class_instance_variable, visitor.visit_member_class_instance_variable(members[5])]
p [:attr_reader, visitor.visit_member_attr_reader(members[6])]
p [:attr_writer, visitor.visit_member_attr_writer(members[7])]
p [:attr_accessor, visitor.visit_member_attr_accessor(members[8])]
p [:public, visitor.visit_member_public(members[9])]
p [:method_definition, visitor.visit_member_method_definition(members[10])]
p [:alias, visitor.visit_member_alias(members[11])]
p [:private, visitor.visit_member_private(members[12])]
