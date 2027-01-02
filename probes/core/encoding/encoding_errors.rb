# encoding: UTF-8
# targets: Encoding::Converter#last_error Encoding::Converter#primitive_convert Encoding::Converter#primitive_errinfo Encoding::Converter#putback Encoding::InvalidByteSequenceError#destination_encoding Encoding::InvalidByteSequenceError#destination_encoding_name Encoding::InvalidByteSequenceError#error_bytes Encoding::InvalidByteSequenceError#incomplete_input? Encoding::InvalidByteSequenceError#readagain_bytes Encoding::InvalidByteSequenceError#source_encoding Encoding::InvalidByteSequenceError#source_encoding_name
["abc", "a\xC2b", "x\xC2"].each do |s|
  conv = Encoding::Converter.new("UTF-8", "US-ASCII")
  src = s.dup
  dst = +""
  result = conv.primitive_convert(src, dst)
  p [:convert, result, src.bytes, dst.bytes, conv.primitive_errinfo]
  error = conv.last_error
  if error
    p [:encodings, error.source_encoding, error.source_encoding_name, error.destination_encoding, error.destination_encoding_name]
    p [:bytes, error.error_bytes.bytes, error.incomplete_input?, error.readagain_bytes&.bytes, conv.putback.bytes]
  else
    p [:success, error]
  end
end
