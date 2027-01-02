# targets: ERB::Compiler::Scanner.default_scanner= ERB::Compiler::Scanner.regist_scanner ERB::Compiler::Scanner.register_scanner
require "erb"
s = ERB::Compiler::Scanner
s.default_scanner = ERB::Compiler::TrimScanner
p [:before, s.make_scanner("", "custom", false).class]
s.register_scanner(ERB::Compiler::SimpleScanner, "custom", false)
s.regist_scanner(ERB::Compiler::ExplicitScanner, "custom", true)
p [:after, s.make_scanner("", "custom", false).class, s.make_scanner("", "custom", true).class]
