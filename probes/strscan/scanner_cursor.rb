# targets: StringScanner#beginning_of_line? StringScanner#bol? StringScanner#fixed_anchor? StringScanner#inspect StringScanner#pointer StringScanner#pointer= StringScanner#rest StringScanner#rest? StringScanner#rest_size
require "strscan"
s = StringScanner.new("ab\néxyz")
p [:anchors, s.fixed_anchor?, StringScanner.new("a", fixed_anchor: true).fixed_anchor?]
[0, 2, 3, 5, -1, 8, 9, -9].each do |i|
  begin
    s.pointer = i
    p [:cursor, i, s.pointer, s.bol?, s.beginning_of_line?, s.rest, s.rest?, s.rest_size, s.inspect]
  rescue RangeError => e
    p [:cursor, i, e.class, s.pointer]
  end
end
