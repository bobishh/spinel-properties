s = "x".tr("^a", "é")
p [s.bytes, s.encoding.name, s.ascii_only?, s.valid_encoding?]
e = Regexp.escape(s)
p [e.bytes, e.encoding.name, e.ascii_only?, e.valid_encoding?]
