
def run_request(f)
  x = f[1].to_f
  y = f[2].to_f
  n = f[3].to_i
  case f[0]
  when "float_adjacent"
    [x.next_float,x.prev_float,x.next_float.prev_float]
  when "float_props"
    z=x/y
    [z.finite?,z.infinite?,z.nan?]
  when "float_sign"
    [x.negative?,x.positive?,x.zero?,1.0/x]
  when "float_divmod"
    [x.divmod(y),x.remainder(y)]
  when "float_exact"
    x.to_r
  when "float_approx"
    x.rationalize(y.abs/100.0)
  when "float_parts"
    [x.numerator,x.denominator]
  when "float_format"
    [x.to_s,Float(x.to_s)]
  when "float_coercion"
    x.coerce(n)
  when "float_power"
    x**(n*0.5)
  when "float_rounding"
    [x.round(n,half: :down),x.round(n,half: :even)]
  when "float_truncate"
    [x.truncate(n),x.floor(n),x.ceil(n)]
  end

end
