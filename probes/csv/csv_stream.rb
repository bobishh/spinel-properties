# targets: CSV#each CSV#gets CSV#readline CSV#shift CSV#eof CSV#eof? CSV#rewind CSV#read CSV#readlines CSV#line CSV#lineno
require "csv"
csv = CSV.new("a,b\n\n\"c\nd\",e\nlast,")
p [:before, csv.eof?, csv.lineno]
p [:first, csv.gets, csv.line, csv.lineno]
p [:blank, csv.readline, csv.lineno]
p [:rest, csv.shift, csv.readlines, csv.eof, csv.shift]
begin
  csv.readline
rescue EOFError => e
  p [:end, e.class]
end
csv.rewind
p [:again, csv.lineno, csv.each.to_a]
csv.rewind
p [:read, csv.read]
