# targets: Test::Unit::Color#+ Test::Unit::Color#== Test::Unit::Color#background? Test::Unit::Color#bold? Test::Unit::Color#escape_sequence Test::Unit::Color#foreground? Test::Unit::Color#intensity? Test::Unit::Color#italic? Test::Unit::Color#name Test::Unit::Color#sequence Test::Unit::Color#underline? Test::Unit::Color.parse_256_color Test::Unit::MixColor#+ Test::Unit::MixColor#== Test::Unit::MixColor#colors Test::Unit::MixColor#escape_sequence Test::Unit::MixColor#sequence Test::Unit::ColorScheme#[] Test::Unit::ColorScheme#[]= Test::Unit::ColorScheme#each Test::Unit::ColorScheme#to_hash Test::Unit::ColorScheme.[] Test::Unit::ColorScheme.[]= Test::Unit::ColorScheme.all Test::Unit::ColorScheme.available_colors Test::Unit::ColorScheme.default Test::Unit::ColorScheme.default_for_256_colors Test::Unit::ColorScheme.default_for_8_colors
require "test/unit/color-scheme"
c = Test::Unit::Color
a = c.new("red", bold: true, italic: true, intensity: true)
b = c.new("blue", background: true, underline: true)
p [:traits, a.name, a.bold?, a.italic?, a.intensity?, a.foreground?, b.background?, b.underline?]
p [:compare, a == b, a.sequence, b.escape_sequence]
mix = a + b
p [:mixed, mix.colors.size, mix.sequence, mix.escape_sequence, mix == a + b, (mix + a).colors.size]
p [:palette, c.parse_256_color("000"), c.parse_256_color("555")]
begin
  c.parse_256_color("666")
rescue c::ParseError => e
  p [:invalid, e.class]
end
s = Test::Unit::ColorScheme
p [:defaults, s.default.class, s.available_colors.is_a?(Integer), s.default_for_8_colors.class, s.default_for_256_colors.class]
s[:custom_fixture] = {"alpha"=>a}
scheme = s["custom_fixture"]
scheme[:beta] = b
names = []
scheme.each { |k,v| names << k }
p [:custom, names, scheme[:beta] == b, scheme[:absent], scheme.to_hash.keys.sort, s.all.class]
