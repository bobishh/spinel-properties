# targets: Array#to_csv
require "csv"
row = ["a,b", "x\"y", "line\nbreak", nil, "", 4]
p [:default, row.to_csv]
p [:separators, row.to_csv(col_sep: "|", row_sep: "\r\n")]
p [:empty, [].to_csv]
