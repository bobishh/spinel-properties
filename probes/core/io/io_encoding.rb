# targets: IO#binmode IO#binmode? IO#external_encoding IO#internal_encoding IO#set_encoding IO#set_encoding_by_bom
["\xEF\xBB\xBFx", "x", ""].each do |s|
  File.binwrite("data", s)
  File.open("data", "rb") do |io|
    p [:detect, io.binmode?, io.set_encoding_by_bom, io.external_encoding, io.tell]
    p [:encoding, io.set_encoding("UTF-8").equal?(io), io.internal_encoding, io.read]
    p [:binary, io.binmode.equal?(io), io.external_encoding]
  end
end
