# targets: CGI::Escape#escape CGI::Escape#escapeHTML CGI::Escape#escapeURIComponent CGI::Escape#escape_uri_component CGI::Escape#unescape CGI::Escape#unescapeHTML CGI::Escape#unescapeURIComponent CGI::Escape#unescape_uri_component
require "erb"
[:escape, :escapeHTML, :escapeURIComponent, :escape_uri_component, :unescape, :unescapeHTML, :unescapeURIComponent, :unescape_uri_component].each do |key|
  implementation = CGI.method(key).super_method
  p [key, implementation.owner, implementation.call("a+b λ<&"), implementation.call("%zz&#x41;")]
end
