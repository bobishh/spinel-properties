# targets: RBS::Buffer#content RBS::Buffer#inspect RBS::Buffer#last_position RBS::Buffer#lines RBS::Buffer#loc_to_pos RBS::Buffer#name RBS::Buffer#pos_to_loc RBS::Buffer#ranges RBS::Location#== RBS::Location#[] RBS::Location#_add_optional_child RBS::Location#_add_optional_no_child RBS::Location#_add_required_child RBS::Location#_optional_keys RBS::Location#_required_keys RBS::Location#add_optional_child RBS::Location#add_required_child RBS::Location#aref RBS::Location#buffer RBS::Location#each_optional_key RBS::Location#each_required_key RBS::Location#end_column RBS::Location#end_line RBS::Location#end_loc RBS::Location#end_pos RBS::Location#inspect RBS::Location#key? RBS::Location#name RBS::Location#optional_key? RBS::Location#range RBS::Location#required_key? RBS::Location#source RBS::Location#start_column RBS::Location#start_line RBS::Location#start_loc RBS::Location#start_pos RBS::Location#to_json RBS::Location#to_s RBS::Location.new RBS::Location.to_string
require "rbs"
require "json"
b = RBS::Buffer.new(name: "box.rbs", content: "é\nBox[A]\n")
p [:source, b.name, b.content, b.lines, b.last_position, b.ranges, b.inspect.sub(/:\d+ /, ":id ")]
[0, 1, 2, b.last_position].each do |i|
  line = b.pos_to_loc(i)
  p [:position, i, line, b.loc_to_pos(line)]
end
loc = RBS::Location.new(b, 2, 8)
loc.add_required_child(:name, 2...5)
loc.add_optional_child(:argument, 6...7)
loc._add_required_child(:opening, 5, 6)
loc._add_optional_child(:closing, 7, 8)
loc._add_optional_no_child(:missing)
p [:location, loc.buffer.equal?(b), loc.name, loc.source, loc.range, loc.to_s, loc.to_json, loc.inspect.sub(/:\d+ /, ":id ")]
p [:span, loc.start_line, loc.start_column, loc.end_line, loc.end_column, loc.start_pos, loc.end_pos, loc.start_loc, loc.end_loc]
p [:children, loc._required_keys, loc._optional_keys, loc.each_required_key.to_a, loc.each_optional_key.to_a]
p [:child, loc[:name].source, loc.aref(:argument).source, loc[:missing], loc.key?(:absent), loc.required_key?(:opening), loc.optional_key?(:missing)]
p [:compare, loc == RBS::Location.new(b, 2, 8), RBS::Location.to_string(loc), RBS::Location.to_string(nil)]
