# targets: String#to_c String#to_r
["", "bad", " -1.25tail", "+3/4", "1_2e-2", "i", "3-2i", "1/2+3/4i", "1/0"].each do |s|
  begin
    r = s.to_r
    p [:rational, s, r.numerator, r.denominator]
  rescue ZeroDivisionError => e
    p [:rational, s, e.class]
  end
  begin
    c = s.to_c
    p [:complex, s, c.real, c.imaginary]
  rescue ZeroDivisionError => e
    p [:complex, s, e.class]
  end
end
