# targets: UnicodeNormalize.hangul_comp_one UnicodeNormalize.hangul_decomp_one
require "unicode_normalize/normalize"
["가", "각", "힣", "가!", "z"].each do |s|
  decomposed = UnicodeNormalize.hangul_decomp_one(s)
  p [:parts, s.codepoints, decomposed.codepoints, UnicodeNormalize.hangul_comp_one(decomposed) == s]
end
p [:empty, UnicodeNormalize.hangul_comp_one("")]
