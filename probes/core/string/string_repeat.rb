# targets: String#*
["", "a\0", "é", "\xFF".b].each do |s|
  [-1, 0, 1, 3].each do |n|
    begin
      result = s * n
      p [:repeat, s.bytes, n, result.bytes, result.encoding.name, result.frozen?]
    rescue ArgumentError => e
      p [:repeat, s.bytes, n, e.class]
    end
  end
end
