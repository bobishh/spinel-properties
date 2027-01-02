# targets: Base64.decode64 Base64.encode64 Base64.strict_decode64 Base64.strict_encode64 Base64.urlsafe_decode64 Base64.urlsafe_encode64
require "base64"
["", "a", "ab", "abc", "\xFB\xFF\0".b, "é" * 24].each do |s|
  standard = Base64.encode64(s)
  strict = Base64.strict_encode64(s)
  url = Base64.urlsafe_encode64(s, padding: false)
  p [:standard, standard, Base64.decode64(standard).bytes == s.bytes]
  p [:strict, strict, Base64.strict_decode64(strict).bytes == s.bytes]
  p [:url, url, Base64.urlsafe_decode64(url).bytes == s.bytes]
end
["A", "YQ", "YQ==\n", "Y!Q=="].each do |s|
  p [:lenient, s, Base64.decode64(s).bytes]
  begin
    p [:strict_input, s, Base64.strict_decode64(s).bytes]
  rescue ArgumentError => e
    p [:strict_input, s, e.class]
  end
  begin
    p [:url_input, s, Base64.urlsafe_decode64(s).bytes]
  rescue ArgumentError => e
    p [:url_input, s, e.class]
  end
end
