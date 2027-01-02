# targets: RBS::Writer#attribute RBS::Writer#format_annotation RBS::Writer#indent RBS::Writer#indentation RBS::Writer#method_name RBS::Writer#name_and_args RBS::Writer#name_and_params RBS::Writer#out RBS::Writer#prefix RBS::Writer#preserve! RBS::Writer#preserve? RBS::Writer#preserve_empty_line RBS::Writer#put_lines RBS::Writer#puts RBS::Writer#write RBS::Writer#write_annotation RBS::Writer#write_comment RBS::Writer#write_decl RBS::Writer#write_def RBS::Writer#write_loc_source RBS::Writer#write_member RBS::Writer#write_use_directive
require "rbs"
require "json"
input = "# resolve-type-names: true\nuse Util::Entry as Item, Support::*\n\n# A typed box\n%a{demo class}\nclass Box[A] < Base[String]\n  include Read[A]\n  extend Build\n  prepend Label\n  @value: A\n  @@count: Integer\n  self.@name: String\n  attr_reader name: String\n  attr_writer value: A\n  attr_accessor size: Integer\n  public\n  # Compare\n  %a{checked}\n  def same?: (A other) -> bool\n  alias equal? same?\n  private\n  class Nested\n  end\nend\n\nmodule Read[T] : _View[T]\n  def get: () -> T\nend\ninterface _View[out T]\n  def get: () -> T\nend\ntype maybe[A] = A?\nVALUE: Integer\n$debug: bool\nclass Crate = Box\nmodule Look = Read\n"
buf, dirs, decls = RBS::Parser.parse_signature(input)
members = decls.first.members
require "stringio"
out = StringIO.new
w = RBS::Writer.new(out: out)
w.write(decls)
p [:signature, w.out.equal?(out), RBS::Parser.parse_signature(out.string).last.size, w.preserve?]
out.string = +""
klass = decls.first
w.write_use_directive(dirs[1])
w.write_comment(klass.comment)
w.write_annotation(klass.annotations)
w.indent(4) do
  p [:indent, w.prefix, w.indentation, w.format_annotation(klass.annotations.first), w.method_name(:"a b")]
  w.write_member(members[0])
  w.write_def(members[10])
  w.put_lines("one\n  two\n", leading_spaces: 2)
  w.puts("end")
end
w.preserve_empty_line(klass, decls[1])
w.write_decl(decls[1])
w.preserve!
w.write_loc_source(members[11]) { w.puts("alias") }
p [:render, w.preserve?, out.string]
p [:names, w.name_and_params(klass.name, klass.type_params), w.name_and_args(klass.super_class.name, klass.super_class.args), w.attribute(:reader, members[6])]
