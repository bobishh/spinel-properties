# targets: Kconv.guess Kconv.iseuc Kconv.isjis Kconv.issjis Kconv.isutf8 Kconv.kconv Kconv.toeuc Kconv.tojis Kconv.tolocale Kconv.tosjis Kconv.toutf16 Kconv.toutf32 Kconv.toutf8 String#iseuc String#isjis String#issjis String#isutf8 String#kconv String#toeuc String#tojis String#tolocale String#tosjis String#toutf16 String#toutf32 String#toutf8
require "rubygems"
require "kconv"
text = "日本語"
jis = Kconv.tojis(text)
sjis = Kconv.tosjis(text)
euc = Kconv.toeuc(text)
p [Kconv.kconv(jis, Kconv::UTF8, Kconv::JIS), text.kconv(Kconv::JIS).bytes]
p [Kconv.guess(jis).name, Kconv.isjis(jis), Kconv.iseuc(euc), Kconv.issjis(sjis), Kconv.isutf8(text)]
p [jis.isjis, euc.iseuc, sjis.issjis, text.isutf8]
p [Kconv.toutf8(jis), Kconv.toutf16(text).bytes, Kconv.toutf32(text).bytes, Kconv.tolocale(text).bytes]
p [text.tojis.bytes, text.tosjis.bytes, text.toeuc.bytes, jis.toutf8, text.toutf16.bytes, text.toutf32.bytes, text.tolocale.bytes]
p ["\xff".b.isutf8, "".tojis.bytes]
