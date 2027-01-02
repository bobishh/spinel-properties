
def run_request(f)
  z = Complex(f[1].to_i, f[2].to_i)
  w = Complex(f[3].to_i, f[4].to_i)
  n = f[5].to_i
  case f[0]
  when "cx_conj"
    [z.conjugate,z.abs2,z*z.conjugate]
  when "cx_coords"
    [z.rect,z.polar]
  when "cx_power"
    z**n
  when "cx_quo"
    [z.quo(w),z.fdiv(w)]
  when "cx_reduction"
    k=z.quo(w)
    [k.numerator,k.denominator]
  when "cx_real"
    [z.to_f,z.to_i,z.to_r]
  when "cx_coerce"
    z.coerce(n)
  when "cx_equal"
    [z==w,z.eql?(w),z==z.real]
  when "cx_text"
    [z.to_s,Complex(z.to_s)]
  when "cx_ops"
    [z+w,z-w,z*w]
  end

end
