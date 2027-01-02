# targets: TypeProf::CodePosition.from_lsp TypeProf::CodePosition#lineno TypeProf::CodePosition#column TypeProf::CodePosition#left TypeProf::CodePosition#inspect TypeProf::CodePosition#right TypeProf::CodePosition#to_s TypeProf::CodePosition#to_lsp TypeProf::CodePosition#== TypeProf::CodePosition#eql? TypeProf::CodePosition#hash TypeProf::CodePosition#<=> TypeProf::CodeRange.[] TypeProf::CodeRange#last TypeProf::CodeRange#first TypeProf::CodeRange#to_s TypeProf::CodeRange#inspect TypeProf::CodeRange#to_lsp TypeProf::CodeRange#== TypeProf::CodeRange#eql? TypeProf::CodeRange#hash TypeProf::CodeRange#<=> TypeProf::CodeRange#include? TypeProf::CodeRange.from_node TypeProf::Diagnostic#node TypeProf::Diagnostic#msg TypeProf::Diagnostic#tags TypeProf::Diagnostic#code_range TypeProf::Diagnostic#to_lsp TypeProf::Diagnostic#reuse
require "typeprof"
pos = TypeProf::CodePosition.from_lsp(line: 2, character: 1)
p [:start, pos.lineno, pos.column, pos.left.inspect, pos.right.to_s, pos.to_lsp]
other = pos.right.left
p [:ordering, pos == other, pos.eql?(other), pos.hash == other.hash, pos <=> other.right]
begin
  pos.left.left
rescue RuntimeError => e
  p [:negative, e.class]
end
range = TypeProf::CodeRange[3, 1, 3, 5]
copy = TypeProf::CodeRange.new(pos,range.last)
p [:display, range.first, range.last, range.to_s, range.inspect, range.to_lsp]
p [:equality, range == copy, range.eql?(copy), range.hash == copy.hash, range <=> copy]
p [:bounds, range.include?(pos.left), range.include?(pos), range.include?(range.last)]
node = Prism.parse('"😀"').value
p [:unicode, TypeProf::CodeRange.from_node(node), TypeProf::CodeRange.from_node(node,Encoding::UTF_8)]
program = TypeProf::Core::AST.parse_rb("demo.rb","a = 1; a")
d = TypeProf::Diagnostic.new(program,:code_range,"example",tags: [:unnecessary, :deprecated])
p [:diagnostic, d.node.class, d.msg, d.tags, d.code_range, d.to_lsp]
d.reuse(program.body.stmts.last)
p [:updated, d.to_lsp(severity: :hint)]
