# targets: CSV.parse CSV.parse_line CSV.generate CSV.generate_line CSV.generate_lines
require "csv"
rows = [["x", "x"], ["a\nb", "q\"r"], [nil, ""], []]
text = CSV.generate { |out| rows.each { |row| out << row } }
p [:round, text, CSV.parse(text), CSV.generate_lines(rows)]
p [:line, CSV.generate_line(["x,y", nil], row_sep: ""), CSV.parse_line(""), CSV.parse_line("a,b\nc,d")]
begin
  CSV.parse("a,b\n\"bad")
rescue CSV::MalformedCSVError => e
  p [:bad, e.class, e.line_number]
end
