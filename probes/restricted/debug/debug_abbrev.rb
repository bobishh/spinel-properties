# targets: DEBUGGER__::AbbrevCommand::TrieNode#append DEBUGGER__::AbbrevCommand::TrieNode#add_type DEBUGGER__::AbbrevCommand#search DEBUGGER__::AbbrevCommand::TrieNode#[] DEBUGGER__::AbbrevCommand::TrieNode#type DEBUGGER__::AbbrevCommand::TrieNode#candidates DEBUGGER__::AbbrevCommand::TrieNode#types
require "rubygems"
require "debug/abbrev_command"
names = DEBUGGER__::AbbrevCommand.new(draw: %w[draw doodle], drop: %w[drop], pick: %w[pick])
%w[dr dra drop do p z].each do |prefix|
  candidates = []
  choice = names.search(prefix, :unknown) { |matches| candidates.concat(matches) }
  p [prefix, choice, candidates]
end
root = DEBUGGER__::AbbrevCommand::TrieNode.new
child = root.append("a", :alpha)
child.append("b", :alpha)
child.append("c", :alpha)
p [root["a"].equal?(child), root["d"], child.type, root.candidates]
child.add_type(:alpha)
p child.types
child.add_type(:another)
p [child.types, child.type]
