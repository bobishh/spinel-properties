
def run_request(f)
  r = Rational(f[1].to_i, f[2].to_i)
  s = Rational(f[3].to_i,f[4].to_i)
  n = f[5].to_i
  case f[0]
  when "rat_norm"
    [r.numerator,r.denominator]
  when "rat_recip"
    r**n
  when "rat_parts"
    [r.divmod(s),r.remainder(s)]
  when "rat_rnd"
    [r.round(n,half: :even),r.round(n,half: :down)]
  when "rat_trunc"
    [r.floor(n),r.ceil(n),r.truncate(n)]
  when "rat_approx"
    r.rationalize(s)
  when "rat_coerce"
    [r.coerce(n),r.coerce(s.to_f)]
  when "rat_cmp"
    [r<=>s.to_f,r==s.to_f,r.eql?(s.to_f)]
  when "rat_ops"
    [r+s,r-s,r*s,r/s]
  when "rat_string"
    [r.to_s,Rational(r.to_s)]
  end

end
