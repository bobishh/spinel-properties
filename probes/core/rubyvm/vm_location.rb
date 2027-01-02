# targets: RubyVM::AbstractSyntaxTree::Node#locations RubyVM::AbstractSyntaxTree::Location#first_column RubyVM::AbstractSyntaxTree::Location#first_lineno RubyVM::AbstractSyntaxTree::Location#last_column RubyVM::AbstractSyntaxTree::Location#last_lineno RubyVM::AbstractSyntaxTree::Location#inspect
["", "x = 'λ'\nx + 1"].each do |src|
  node = RubyVM::AbstractSyntaxTree.parse(src)
  loc = node.locations.first
  p [:range, loc.first_lineno, loc.first_column, loc.last_lineno, loc.last_column, loc.inspect.include?("Location")]
end
