# targets: CSV::Table#<< CSV::Table#[]= CSV::Table#by_col! CSV::Table#by_row! CSV::Table#by_col_or_row! CSV::Table#delete CSV::Table#delete_if CSV::Table#push
require "csv"
t = CSV.parse("a,b\n1,2\n", headers: true)
p [:rows, t.by_row!.mode, (t << [3, 4]).equal?(t), t.push([5]).to_a]
t[0] = [0, 1]
p [:cols, t.by_col!.mode, t[0]]
t["c"] = [7, 8]
p [:assign, t.to_a, t.delete("b")]
t.delete_if { |k, values| k == "a" }
p [:mixed, t.by_col_or_row!.mode, t.to_a, t.delete(9)]
