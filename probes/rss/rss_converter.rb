# targets: RSS::Converter#convert RSS::Converter#def_convert RSS::Converter#def_else_enc RSS::Converter#def_iconv_convert RSS::Converter#def_same_enc RSS::Converter#def_to_euc_jp_from_iso_2022_jp RSS::Converter#def_to_euc_jp_from_shift_jis RSS::Converter#def_to_euc_jp_from_utf_8 RSS::Converter#def_to_iso_2022_jp_from_euc_jp RSS::Converter#def_to_iso_8859_1_from_utf_8 RSS::Converter#def_to_shift_jis_from_euc_jp RSS::Converter#def_to_shift_jis_from_utf_8 RSS::Converter#def_to_utf_8_from_euc_jp RSS::Converter#def_to_utf_8_from_iso_8859_1 RSS::Converter#def_to_utf_8_from_shift_jis RSS::Converter#def_uconv_convert_if_can
require "rss"
c = RSS::Converter.new("UTF-8")
p [:default, c.convert(nil), c.convert("λ")]
c.def_convert { |v| v }
p [:literal, c.convert("text")]
c.def_same_enc
p [:same, c.convert("λ")]
begin
  c.def_iconv_convert("UTF-8","UTF-8")
rescue RSS::Error, LoadError => e
  p [:iconv, e.class]
end
begin
  c.def_else_enc("UTF-8","UTF-8")
rescue RSS::Error, LoadError => e
  p [:alternate, e.class]
end
begin
  c.def_uconv_convert_if_can("u8toeuc", "EUC-JP", "UTF-8", "-We")
  p [:ascii, c.convert("ABC").bytes]
rescue RSS::Error, LoadError => e
  p [:fallback, e.class]
end
begin
  c.def_to_euc_jp_from_iso_2022_jp
  p [:def_to_euc_jp_from_iso_2022_jp, c.convert("ABC").bytes, c.convert(false)]
rescue LoadError, RSS::Error => e
  p [:def_to_euc_jp_from_iso_2022_jp, e.class]
end
begin
  c.def_to_euc_jp_from_shift_jis
  p [:def_to_euc_jp_from_shift_jis, c.convert("ABC").bytes, c.convert(false)]
rescue LoadError, RSS::Error => e
  p [:def_to_euc_jp_from_shift_jis, e.class]
end
begin
  c.def_to_euc_jp_from_utf_8
  p [:def_to_euc_jp_from_utf_8, c.convert("ABC").bytes, c.convert(false)]
rescue LoadError, RSS::Error => e
  p [:def_to_euc_jp_from_utf_8, e.class]
end
begin
  c.def_to_iso_2022_jp_from_euc_jp
  p [:def_to_iso_2022_jp_from_euc_jp, c.convert("ABC").bytes, c.convert(false)]
rescue LoadError, RSS::Error => e
  p [:def_to_iso_2022_jp_from_euc_jp, e.class]
end
begin
  c.def_to_iso_8859_1_from_utf_8
  p [:def_to_iso_8859_1_from_utf_8, c.convert("ABC").bytes, c.convert(false)]
rescue LoadError, RSS::Error => e
  p [:def_to_iso_8859_1_from_utf_8, e.class]
end
begin
  c.def_to_shift_jis_from_euc_jp
  p [:def_to_shift_jis_from_euc_jp, c.convert("ABC").bytes, c.convert(false)]
rescue LoadError, RSS::Error => e
  p [:def_to_shift_jis_from_euc_jp, e.class]
end
begin
  c.def_to_shift_jis_from_utf_8
  p [:def_to_shift_jis_from_utf_8, c.convert("ABC").bytes, c.convert(false)]
rescue LoadError, RSS::Error => e
  p [:def_to_shift_jis_from_utf_8, e.class]
end
begin
  c.def_to_utf_8_from_euc_jp
  p [:def_to_utf_8_from_euc_jp, c.convert("ABC").bytes, c.convert(false)]
rescue LoadError, RSS::Error => e
  p [:def_to_utf_8_from_euc_jp, e.class]
end
begin
  c.def_to_utf_8_from_iso_8859_1
  p [:def_to_utf_8_from_iso_8859_1, c.convert("ABC").bytes, c.convert(false)]
rescue LoadError, RSS::Error => e
  p [:def_to_utf_8_from_iso_8859_1, e.class]
end
begin
  c.def_to_utf_8_from_shift_jis
  p [:def_to_utf_8_from_shift_jis, c.convert("ABC").bytes, c.convert(false)]
rescue LoadError, RSS::Error => e
  p [:def_to_utf_8_from_shift_jis, e.class]
end
