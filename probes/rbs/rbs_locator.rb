# targets: RBS::Locator#buffer RBS::Locator#decls RBS::Locator#dirs RBS::Locator#find RBS::Locator#find2 RBS::Locator#find_in_decl RBS::Locator#find_in_directive RBS::Locator#find_in_loc RBS::Locator#find_in_member RBS::Locator#find_in_method_type RBS::Locator#find_in_type RBS::Locator#find_in_type_param RBS::Locator#test_loc
require "rbs"
require "json"
input = "# resolve-type-names: true\nuse Util::Entry as Item, Support::*\n\n# A typed box\n%a{demo class}\nclass Box[A] < Base[String]\n  include Read[A]\n  extend Build\n  prepend Label\n  @value: A\n  @@count: Integer\n  self.@name: String\n  attr_reader name: String\n  attr_writer value: A\n  attr_accessor size: Integer\n  public\n  # Compare\n  %a{checked}\n  def same?: (A other) -> bool\n  alias equal? same?\n  private\n  class Nested\n  end\nend\n\nmodule Read[T] : _View[T]\n  def get: () -> T\nend\ninterface _View[out T]\n  def get: () -> T\nend\ntype maybe[A] = A?\nVALUE: Integer\n$debug: bool\nclass Crate = Box\nmodule Look = Read\n"
buf, dirs, decls = RBS::Parser.parse_signature(input)
members = decls.first.members
l = RBS::Locator.new(buffer: buf, dirs: dirs, decls: decls)
p [:index, l.buffer.content == input, l.dirs.size, l.decls.size]
p [:find, l.find(line: 19, column: 15).map(&:class), l.find2(line: 19, column: 15).last.map(&:class)]
m = members[10]
sig = m.overloads.first.method_type
pos = sig.location.start_pos + 1
p [:test, l.test_loc(pos, location: m.location), l.test_loc(0, location: m.location)]
a = []
l.find_in_decl(pos, decl: decls.first, array: a)
l.find_in_member(pos, member: m, array: a)
l.find_in_method_type(pos, method_type: sig, array: a)
l.find_in_type(pos, type: sig.type.required_positionals.first.type, array: a)
l.find_in_loc(pos, location: m.location, array: a)
p [:method, a.map(&:class)]
a = []
param = decls.first.type_params.first
l.find_in_type_param(param.location.start_pos, type_param: param, array: a)
l.find_in_directive(dirs[1].location.start_pos + 4, dirs[1], a)
p [:context, a.map(&:class)]
