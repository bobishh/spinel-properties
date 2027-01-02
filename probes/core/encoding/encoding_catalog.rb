# targets: Encoding#inspect Encoding#name Encoding#to_s Encoding.aliases Encoding.list Encoding.name_list
names = Encoding.name_list
known = Encoding.list
aliases = Encoding.aliases
[Encoding::UTF_8, Encoding::US_ASCII, Encoding::BINARY].each do |enc|
  p [:entry, enc.name, enc.to_s, enc.inspect, names.include?(enc.name), known.include?(enc)]
end
["BINARY", "ASCII", "UTF-8", "missing-charset"].each do |name|
  p [:alias, name, aliases[name], names.include?(name)]
end
