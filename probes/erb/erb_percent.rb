# targets: ERB::Compiler::PercentLine#to_s ERB::Compiler::PercentLine#value ERB::Compiler::TrimScanner#percent_line ERB::Compiler::TrimScanner#scan ERB::Compiler::TrimScanner#scan_line ERB::Compiler::TrimScanner#is_erb_stag?
require "erb"
s = ERB::Compiler::TrimScanner.new("% x=2\n%%done\n", nil, true)
p [:tags, s.is_erb_stag?("<%="), s.is_erb_stag?("<%%")]
s.scan { |token| p [:scan, token.to_s] }
s.percent_line(+"% hi\n") { |token| p [:percent, token.value, token.to_s] }
s.scan_line("a<%= 2 %>\n") { |token| p [:plain, token] }
