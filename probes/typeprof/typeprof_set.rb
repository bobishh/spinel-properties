# targets: TypeProf::Core::Set.[] TypeProf::Core::Set#dup TypeProf::Core::Set#<< TypeProf::Core::Set#include? TypeProf::Core::Set#empty? TypeProf::Core::Set#size TypeProf::Core::Set#to_a TypeProf::Core::Set#- TypeProf::Core::Set#internal_hash TypeProf::Core::Set#each TypeProf::Core::Set#delete TypeProf::Core::Set#pretty_print TypeProf::Core::Set#merge TypeProf::Core::Set#clear
require "typeprof"
require "pp"
set = TypeProf::Core::Set[:a,:b,:a]
copy = set.dup
set << :c
p [:members, set.include?(:b), set.include?(:d), set.empty?, set.size, set.to_a]
p [:diff, (set-copy).to_a, copy.internal_hash]
acc = []
set.each { |item| acc << item }
p [:order, acc, set.delete(:a), copy.to_a]
formatter = PP.new(+"")
formatter.guard_inspect_key { set.pretty_print(formatter) }
formatter.flush
p [:display, formatter.output]
begin
  set << :b
rescue RuntimeError => e
  p [:duplicate, e.class]
end
begin
  set.merge(copy)
rescue NotImplementedError => e
  p [:merge, e.class]
end
set.clear
p [:empty, set.empty?, set.to_a]
