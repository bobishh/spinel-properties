# targets: CSV.instance CSV#<< CSV#add_row CSV#puts CSV#string CSV#close CSV#closed? CSV#flush
require "csv"
s = +""
out = CSV.instance(s, col_sep: ";")
p [:same, out.equal?(CSV.instance(s, col_sep: ";"))]
p [:append, (out << [nil, ""]).equal?(out), out.add_row(["x;y"]).equal?(out)]
out.puts(["a", "b"])
out.flush
p [:text, out.string, out.closed?]
out.close
p [:closed, out.closed?]
