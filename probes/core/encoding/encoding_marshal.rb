# targets: Encoding#_dump Encoding._load
[Encoding::UTF_8, Encoding::US_ASCII, Encoding::BINARY].each do |enc|
  data = enc._dump(0)
  loaded = Encoding._load(data)
  p [:encoding, data, data.encoding.name, loaded, loaded.class, loaded.equal?(data)]
end
p [:unknown, Encoding._load("missing-charset")]
