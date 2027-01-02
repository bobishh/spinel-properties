# targets: Prism::Relocation::Repository#enter Prism::Relocation::Repository#reify! Prism::Relocation::Entry#reify!
require "rubygems"
require "prism"
require "prism/relocation"
code = "x = 42"
repository = Prism::Relocation.string(code).offsets
node = Prism.parse(code).value.statements.body.first
entry = repository.enter(node.node_id, :location)
repository.reify!
p [entry.start_offset, entry.end_offset]
copy = Prism::Relocation::Entry.new(repository)
copy.reify!({start_offset: entry.start_offset, end_offset: entry.end_offset})
p [copy.start_offset, copy.end_offset]
begin
  copy.start_line
rescue Prism::Relocation::Entry::MissingValueError => error
  p error.class
end
