# targets: Prism::ASCIISource#character_column Prism::ASCIISource#character_offset Prism::ASCIISource#code_units_cache Prism::ASCIISource#code_units_column Prism::ASCIISource#code_units_offset Prism::CodeUnitsCache#[] Prism::Source#character_column Prism::Source#character_offset Prism::Source#code_units_cache Prism::Source#code_units_column Prism::Source#code_units_offset Prism::Source#column Prism::Source#deep_freeze Prism::Source#encoding Prism::Source#line Prism::Source#line_end Prism::Source#line_start Prism::Source#lines Prism::Source#offsets Prism::Source#replace_offsets Prism::Source#replace_start_line Prism::Source#slice Prism::Source#source Prism::Source#start_line Prism::Source.for
require "prism"
["a\nbc", "é\n𐐀x"].each do |text|
  source = Prism::Source.for(text)
  source.replace_offsets([0, text.byteindex("\n") + 1])
  source.replace_start_line(10)
  p [:source, source.class, source.source, source.encoding, source.lines, source.start_line, source.offsets]
  encoding = Encoding::UTF_16LE
  cache = source.code_units_cache(encoding)
  [0, text.byteindex("\n"), text.byteindex("\n") + 1, text.bytesize, 0].each do |i|
    p [:position, i, source.line(i), source.line_start(i), source.line_end(i), source.column(i), source.slice(0, i)]
    p [:characters, source.character_column(i), source.character_offset(i), source.code_units_column(i, encoding), source.code_units_offset(i, encoding), cache[i]]
  end
  source.deep_freeze
  p [:frozen, source.frozen?, source.source.frozen?, source.offsets.frozen?]
end
