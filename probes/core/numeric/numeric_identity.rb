# targets: Numeric#+@ Numeric#<=> Numeric#clone Numeric#coerce Numeric#conj Numeric#conjugate Numeric#dup Numeric#finite? Numeric#i Numeric#imag Numeric#imaginary Numeric#infinite? Numeric#integer? Numeric#real Numeric#real? Numeric#rect Numeric#rectangular Numeric#to_c
n = Numeric.new
p [:comparison, n <=> n, n <=> Numeric.new, n <=> 1]
p [:identity, (+n).equal?(n), n.dup.equal?(n), n.clone.equal?(n)]
p [:traits, n.integer?, n.finite?, n.infinite?, n.real?, n.real.equal?(n)]
p [:imaginary, n.imag, n.imaginary, n.i.imag.equal?(n), n.to_c.real.equal?(n)]
p [:conjugate, n.conj.equal?(n), n.conjugate.equal?(n)]
p [:coordinates, n.rect[0].equal?(n), n.rect[1], n.rectangular[0].equal?(n), n.rectangular[1]]
p [:coercion, n.coerce(n).length]
begin
  p [:unrelated, n.coerce("text")]
rescue ArgumentError, TypeError => e
  p [:unrelated, e.class]
end
