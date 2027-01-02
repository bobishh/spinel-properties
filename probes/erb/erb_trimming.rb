# targets: ERB::Compiler::TrimScanner#explicit_trim_line ERB::Compiler::TrimScanner#trim_line1 ERB::Compiler::TrimScanner#trim_line2
require "erb"
src = "x<%= 1 %>\r\n<% y %>\n"
a = ERB::Compiler::TrimScanner.new(src, ">", false)
b = ERB::Compiler::TrimScanner.new(src, "<>", false)
c = ERB::Compiler::TrimScanner.new("", "-", false)
one = []
two = []
three = []
a.trim_line1(src) { |tok| one << tok }
b.trim_line2(src) { |tok| two << tok }
c.explicit_trim_line("  <%- x -%>\n") { |tok| three << tok; c.stag = tok if tok == "<%" }
p [:trim, one, two, three]
