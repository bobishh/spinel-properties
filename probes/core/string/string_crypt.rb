# targets: String#crypt
["", "example", "x\0y"].each do |s|
  begin
    result = s.crypt("ab")
    p [:result, s.bytes, result.bytes, result.encoding.name]
  rescue ArgumentError => e
    p [:result, s.bytes, e.class]
  end
end
begin
  p [:salt, "example".crypt("a")]
rescue ArgumentError => e
  p [:salt, e.class]
end
