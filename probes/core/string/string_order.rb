# targets: String#<=> String#===
["", "a", "a\0", "a\0b", "é", "é".b].each do |left|
  ["", "a", "a\0a", "é"].each do |right|
    p [:order, left.bytes, left.encoding.name, right.bytes, left <=> right, left === right]
  end
end
p [:non_string, "a" <=> :a, "a" === :a, "" === nil]
