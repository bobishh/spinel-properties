# targets: ERB::Escape.html_escape ERB::Util.h ERB::Util.html_escape ERB::Util.u ERB::Util.url_encode
require "erb"
["", "<&'\"λ +", "%20\x00", nil].each do |s|
  p [:html, ERB::Escape.html_escape(s.to_s), ERB::Util.h(s), ERB::Util.html_escape(s)]
  p [:url, ERB::Util.u(s), ERB::Util.url_encode(s)]
end
