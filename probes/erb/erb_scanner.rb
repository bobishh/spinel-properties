# targets: ERB::Compiler::ExplicitScanner#scan ERB::Compiler::SimpleScanner#scan ERB::Compiler::Scanner.make_scanner
require "erb"
[nil, "-"].each do |mode|
  src = mode ? "  <%- 1 -%>\nZ" : "a<%= 2 %>b"
  s = ERB::Compiler::Scanner.make_scanner(src, mode, false)
  tokens = []
  s.scan do |t|
    tokens << t
    s.stag = t if t == "<%" || t == "<%="
    s.stag = nil if t == "%>"
  end
  p [mode, s.class, tokens]
end
