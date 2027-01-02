# targets: CSV::Row#<< CSV::Row#[]= CSV::Row#delete CSV::Row#delete_if CSV::Row#push
require "csv"
r = CSV::Row.new(["a", "a"], [1, 2])
r["a", 1] = 9
r["b"] = 3
p [:assign, r.to_a]
p [:append, (r << ["b", 4]).equal?(r), r.push(5, 6).to_a]
p [:delete, r.delete("a"), r.delete("absent"), r.to_a]
r.delete_if { |k, v| k.nil? || v == 9 }
p [:remain, r.to_a]
