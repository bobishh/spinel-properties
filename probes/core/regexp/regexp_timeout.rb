# targets: Regexp#timeout Regexp.timeout Regexp.timeout=
p [:initial, Regexp.timeout, /a/.timeout]
Regexp.timeout = 0.5
p [:default, Regexp.timeout, Regexp.new("a").timeout]
p [:override, Regexp.new("a", timeout: 1.25).timeout]
begin
  Regexp.timeout = 0
  p [:zero, Regexp.timeout]
rescue ArgumentError => e
  p [:zero, e.class, Regexp.timeout]
end
Regexp.timeout = nil
p [:clear, Regexp.timeout]
