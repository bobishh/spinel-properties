# targets: CSV::Row#== CSV::Row#deconstruct CSV::Row#deconstruct_keys CSV::Row#each CSV::Row#each_pair CSV::Row#empty? CSV::Row#field_row? CSV::Row#header_row? CSV::Row#headers CSV::Row#inspect CSV::Row#length CSV::Row#size CSV::Row#to_ary CSV::Row#to_csv CSV::Row#to_h CSV::Row#to_hash CSV::Row#to_s
require "csv"
[CSV::Row.new([], []), CSV::Row.new(["x", "x", "y"], [1, 2]), CSV::Row.new(["x"], [1, 2], true)].each do |r|
  p [:shape, r.headers, r.length, r.size, r.empty?, r.header_row?, r.field_row?, r == r.dup]
  p [:pairs, r.each.to_a, r.each_pair.to_a, r.to_ary, r.to_h, r.to_hash]
  p [:pattern, r.deconstruct, r.deconstruct_keys(nil), r.deconstruct_keys([:x])]
  p [:text, r.to_csv, r.to_s, r.inspect]
end
