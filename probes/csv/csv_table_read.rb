# targets: CSV::Table#== CSV::Table#[] CSV::Table#by_col CSV::Table#by_col_or_row CSV::Table#by_row CSV::Table#dig CSV::Table#each CSV::Table#empty? CSV::Table#headers CSV::Table#inspect CSV::Table#length CSV::Table#mode CSV::Table#size CSV::Table#to_a CSV::Table#to_csv CSV::Table#to_s CSV::Table#values_at
require "csv"
t = CSV.parse("a,b\n1,2\n3,\n", headers: true)
p [:shape, t.headers, t.length, t.size, t.empty?, t.mode, t == t.by_col_or_row]
p [:lookup, t[0].fields, t["a"], t.values_at("b", "a"), t.dig(1, "b")]
p [:rows, t.by_row.each.to_a, t.by_col.each.to_a, t.mode]
p [:text, t.inspect, t.to_a, t.to_csv, t.to_s]
