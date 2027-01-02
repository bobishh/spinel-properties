# targets: Rational#-@ Rational#== Rational#abs Rational#fdiv Rational#hash Rational#inspect Rational#magnitude Rational#negative? Rational#positive? Rational#quo Rational#to_f Rational#to_i Rational#to_r
[-7, 0, 7].each do |n|
  r = Rational(n, 4)
  equivalent = Rational(n * 2, 8)
  p [:identity, r.inspect, r == equivalent, r.hash == equivalent.hash, r.to_r == r]
  p [:sign, -r, r.negative?, r.positive?, r.abs, r.magnitude]
  p [:division, r.fdiv(2), r.quo(2), r.to_i, r.to_f]
  begin
    p [:zero, r.quo(0)]
  rescue ZeroDivisionError => e
    p [:zero, e.class]
  end
end
