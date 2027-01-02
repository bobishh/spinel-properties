# targets: CGI::Escape#escape_uri_component CGI::Escape#unescape_uri_component
# Exercise the library fallback when the optional native extension is unavailable.
$LOADED_FEATURES << "cgi/escape.so"
require "cgi/escape"
["", "a+b/ λ", "%zz", "%2B%20%26"].each do |raw|
  escaped = CGI.escape_uri_component(raw)
  p [raw, escaped, CGI.unescape_uri_component(escaped), CGI.unescape_uri_component(raw)]
end
