# targets: UnicodeNormalize.canonical_ordering_one UnicodeNormalize.nfc_one UnicodeNormalize.nfd_one UnicodeNormalize.normalize UnicodeNormalize.normalized?
require "unicode_normalize/normalize"
["é", "e\u0301", "a\u0315\u0300", "①"].each do |s|
  p [:ordered, UnicodeNormalize.canonical_ordering_one(s).codepoints, UnicodeNormalize.nfc_one(s).codepoints, UnicodeNormalize.nfd_one(s).codepoints]
  [:nfc, :nfd, :nfkc, :nfkd].each do |form|
    out = UnicodeNormalize.normalize(s, form)
    p [form, out.codepoints, UnicodeNormalize.normalized?(s, form), UnicodeNormalize.normalized?(out, form)]
  end
end
begin
  UnicodeNormalize.normalize("x", :bad)
rescue ArgumentError => e
  p [:invalid, e.class]
end
