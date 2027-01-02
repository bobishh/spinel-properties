# encoding: UTF-8
# targets: Encoding::Converter#== Encoding::Converter#convpath Encoding::Converter#destination_encoding Encoding::Converter#inspect Encoding::Converter#source_encoding Encoding::Converter.asciicompat_encoding Encoding::Converter.search_convpath
utf = Encoding::Converter.new("UTF-8", "US-ASCII")
same = Encoding::Converter.new("UTF-8", "US-ASCII")
reverse = Encoding::Converter.new("US-ASCII", "UTF-8")
p [:converter, utf.source_encoding, utf.destination_encoding, utf.inspect]
p [:compare, utf == same, utf == reverse, utf == nil]
p [:path, utf.convpath, Encoding::Converter.search_convpath("UTF-8", "US-ASCII")]
p [:compatible, Encoding::Converter.asciicompat_encoding("UTF-8"), Encoding::Converter.asciicompat_encoding("UTF-16LE")]
begin
  p [:unknown, Encoding::Converter.search_convpath("UTF-8", "no-such-charset")]
rescue Encoding::ConverterNotFoundError => e
  p [:unknown, e.class]
end
