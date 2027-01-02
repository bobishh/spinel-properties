# targets: String#+@ String#-@ String#dedup String#to_s String#to_str
["", "é\0!", "plain"].each do |literal|
  copy = +literal
  canonical = -copy
  interned = copy.dedup
  p [:mutable, copy.frozen?, copy.equal?(literal), (+copy).equal?(copy)]
  p [:identity, copy.to_s.equal?(copy), copy.to_str.equal?(copy)]
  p [:canonical, canonical.frozen?, interned.frozen?, canonical.equal?(interned), canonical.equal?(literal)]
  copy << "!"
  p [:independent, copy.bytes, canonical.bytes, interned.bytes]
  begin
    p [:mutate, canonical << "x"]
  rescue FrozenError => e
    p [:mutate, e.class, canonical.bytes]
  end
end
