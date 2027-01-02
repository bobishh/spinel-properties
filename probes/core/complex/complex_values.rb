# targets: Complex#-@ Complex#angle Complex#arg Complex#finite? Complex#hash Complex#imag Complex#infinite? Complex#inspect Complex#magnitude Complex#phase Complex#rationalize Complex#real? Complex#rectangular Complex#to_c Complex.polar Complex.rect Complex.rectangular
[Complex.rect(3, 4), Complex.rectangular(-3, 0), Complex.polar(2, 0), Complex(0, Float::INFINITY)].each do |c|
  p [:parts, c.inspect, c.real?, c.imag, -c, c.rectangular, c.to_c == c]
  p [:polar, c.angle, c.phase, c.arg, c.magnitude, c.finite?, c.infinite?]
  p [:hash, c.hash == Complex(c.real, c.imag).hash]
  begin
    p [:rational, c.rationalize]
  rescue RangeError => e
    p [:rational, e.class]
  end
end
