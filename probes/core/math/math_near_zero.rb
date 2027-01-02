# targets: Math.expm1 Math.log1p
[-2.0, -1.0, -0.000000001, 0.0, 0.000000001, 1.0].each do |x|
  delta = Math.expm1(x)
  p [:exp, x, delta, (Math.log1p(delta) - x).abs < 1e-14]
  begin
    p [:log, x, Math.log1p(x)]
  rescue Math::DomainError => e
    p [:log, x, e.class]
  end
end
