# targets: RubyVM::AbstractSyntaxTree.parse RubyVM::AbstractSyntaxTree.parse_file RubyVM::AbstractSyntaxTree::Node#type RubyVM::AbstractSyntaxTree::Node#children RubyVM::AbstractSyntaxTree::Node#node_id RubyVM::AbstractSyntaxTree::Node#inspect RubyVM::AbstractSyntaxTree::Node#script_lines RubyVM::AbstractSyntaxTree::Node#source RubyVM::AbstractSyntaxTree::Node#first_column RubyVM::AbstractSyntaxTree::Node#first_lineno RubyVM::AbstractSyntaxTree::Node#last_column RubyVM::AbstractSyntaxTree::Node#last_lineno RubyVM::AbstractSyntaxTree::Node#tokens RubyVM::AbstractSyntaxTree::Node#all_tokens
src = "x = 4\nx + 1"
t = RubyVM::AbstractSyntaxTree.parse(src, keep_tokens: true, keep_script_lines: true)
p [:root, t.type, t.children.first, t.node_id.is_a?(Integer), t.inspect.include?("SCOPE")]
p [:lines, t.source, t.script_lines, t.first_lineno, t.first_column, t.last_lineno, t.last_column]
p [:tokens, t.tokens.map { |v| v[2] }.join, t.all_tokens.size]
File.write("owned_source.rb", src)
p [:file, RubyVM::AbstractSyntaxTree.parse_file("owned_source.rb").type]
begin
  RubyVM::AbstractSyntaxTree.parse("1 +")
rescue SyntaxError => e
  p [:invalid, e.class]
end
