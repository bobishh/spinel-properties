# encoding: UTF-8
# targets: Encoding::UndefinedConversionError#destination_encoding Encoding::UndefinedConversionError#destination_encoding_name Encoding::UndefinedConversionError#error_char Encoding::UndefinedConversionError#source_encoding Encoding::UndefinedConversionError#source_encoding_name
["abc", "xéz", "界"].each do |s|
  begin
    p [:conversion, s.encode("US-ASCII").bytes]
  rescue Encoding::UndefinedConversionError => e
    p [:error, e.error_char.bytes, e.source_encoding, e.source_encoding_name, e.destination_encoding, e.destination_encoding_name]
  end
end
