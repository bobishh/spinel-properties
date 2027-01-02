# targets: Encoding.locale_charmap
name = Encoding.locale_charmap
p [:locale, name, Encoding.find(name) == Encoding.find("locale")]
