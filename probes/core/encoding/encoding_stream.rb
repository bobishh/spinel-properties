# encoding: UTF-8
# targets: Encoding::Converter#convert Encoding::Converter#finish Encoding::Converter#insert_output Encoding::Converter#replacement Encoding::Converter#replacement=
conv = Encoding::Converter.new("UTF-8", "US-ASCII", undef: :replace, invalid: :replace)
p [:initial, conv.replacement]
conv.replacement = "!"
p [:set, conv.replacement]
p [:partial, conv.convert("a\xC3").bytes]
p [:insert, conv.insert_output("x")]
p [:rest, conv.convert("\xA9z\xC2").bytes, conv.finish.bytes]
begin
  p [:finished, conv.convert("x")]
rescue ArgumentError => e
  p [:finished, e.class]
end
