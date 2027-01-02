# targets: CGI::EscapeExt#escape CGI::EscapeExt#escapeHTML CGI::EscapeExt#escapeURIComponent CGI::EscapeExt#escape_html CGI::EscapeExt#escape_uri_component CGI::EscapeExt#h CGI::EscapeExt#unescape CGI::EscapeExt#unescapeHTML CGI::EscapeExt#unescapeURIComponent CGI::EscapeExt#unescape_html CGI::EscapeExt#unescape_uri_component
require "erb"
["", "a+b λ<&", "%zz&#x41;"].each do |s|
  p [:escaped, CGI.escape(s), CGI.escapeURIComponent(s), CGI.escape_uri_component(s)]
  p [:decoded, CGI.unescape(s), CGI.unescapeURIComponent(s), CGI.unescape_uri_component(s)]
  p [:html, CGI.escapeHTML(s), CGI.escape_html(s), CGI.h(s), CGI.unescapeHTML(s), CGI.unescape_html(s)]
end
