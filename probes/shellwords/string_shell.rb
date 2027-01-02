# targets: String#shellescape String#shellsplit
require "shellwords"
["", "a b", "a\nb", "a'b", "é\t$"].each do |arg|
  escaped = arg.shellescape
  p [:escape, arg, escaped, escaped.shellsplit]
end
begin
  p [:invalid, "'unclosed".shellsplit]
rescue ArgumentError => e
  p [:invalid, e.class]
end
