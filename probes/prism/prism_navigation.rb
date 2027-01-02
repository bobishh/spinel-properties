# targets: Prism::Node#breadth_first_search Prism::Node#cached_end_code_units_column Prism::Node#cached_end_code_units_offset Prism::Node#cached_start_code_units_column Prism::Node#cached_start_code_units_offset Prism::Node#comments Prism::Node#end_character_column Prism::Node#end_character_offset Prism::Node#end_column Prism::Node#end_line Prism::Node#end_offset Prism::Node#leading_comments Prism::Node#location Prism::Node#newline? Prism::Node#node_id Prism::Node#pretty_print Prism::Node#save Prism::Node#save_location Prism::Node#script_lines Prism::Node#slice Prism::Node#slice_lines Prism::Node#source_lines Prism::Node#start_character_column Prism::Node#start_character_offset Prism::Node#start_column Prism::Node#start_line Prism::Node#start_offset Prism::Node#static_literal? Prism::Node#to_dot Prism::Node#trailing_comments Prism::Node#tunnel
require "prism"
require "pp"
code = "# head\né = 123 # tail"
result = Prism.parse(code)
result.attach_comments!
root = result.value
n = root.breadth_first_search { |node| node.type == :integer_node }
p [:node, n.node_id, n.location.slice, n.slice, n.slice_lines, n.script_lines, n.source_lines]
p [:bytes, n.start_offset, n.end_offset, n.start_column, n.end_column, n.start_line, n.end_line]
p [:characters, n.start_character_column, n.end_character_column, n.start_character_offset, n.end_character_offset]
cache = result.code_units_cache(Encoding::UTF_16LE)
p [:units, n.cached_start_code_units_column(cache), n.cached_end_code_units_column(cache), n.cached_start_code_units_offset(cache), n.cached_end_code_units_offset(cache)]
stmt = root.statements.body.first
p [:flags, n.newline?, n.static_literal?, stmt.newline?, stmt.static_literal?]
p [:comments, stmt.comments.map(&:slice), stmt.leading_comments.map(&:slice), stmt.trailing_comments.map(&:slice)]
p [:search, root.tunnel(2, 6).map(&:type), root.tunnel(3, 0).map(&:type), root.breadth_first_search { |x| x.type == :hash_node }]
repo = Prism::Relocation.string(code).offsets
value = n.save(repo)
loc = n.save_location(repo)
p [:saved, value.start_offset, value.end_offset, loc.start_offset, loc.end_offset]
q = PP.new(+"")
n.pretty_print(q)
q.flush
p [:formatted, q.output, n.to_dot.include?("IntegerNode")]
