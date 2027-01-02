# targets: CGI::Escape#escapeElement CGI::Escape#escape_element CGI::Escape#unescapeElement CGI::Escape#unescape_element
require "erb"
s = "<A href='x'>x</A><b>b</b>"
v = CGI.escapeElement(s, "a")
w = CGI.escape_element(s, ["B"])
p [:html, v, w, CGI.escape_element(s)]
p [:roundtrip, CGI.unescapeElement(v, "A"), CGI.unescape_element(w, "b")]
