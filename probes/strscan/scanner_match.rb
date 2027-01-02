# targets: StringScanner#matched StringScanner#matched? StringScanner#matched_size StringScanner#post_match StringScanner#pre_match StringScanner#size StringScanner#skip
require "strscan"
s = StringScanner.new("éabc")
p [:initial, s.matched?, s.matched, s.matched_size, s.pre_match, s.post_match, s.size]
[/é/, /(a)(x)?/, /z/, /(?:)/, /bc/, /./].each do |pattern|
  n = s.skip(pattern)
  p [:skip, n, s.pos, s.matched?, s.matched, s.matched_size, s.pre_match, s.post_match, s.size]
end
