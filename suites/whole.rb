
def run_request(f)
  a = f[1].to_i
  b = f[2].to_i
  n = f[3].to_i
  case f[0]
  when "int_magnitude"
    [a.abs,a.abs2,(-a).abs]
  when "int_parity"
    [a.even?,a.odd?,a.next.even?]
  when "int_length"
    [a.bit_length,(~a).bit_length,(a-1).bit_length]
  when "int_order"
    [a.pred,a.succ,a.pred.succ]
  when "int_masks"
    [a.allbits?(b),a.anybits?(b),a.nobits?(b)]
  when "int_digits"
    a.digits(n)
  when "int_gcd"
    [a.gcdlcm(b),a.gcd(b),a.lcm(b)]
  when "int_root"
    Integer.sqrt(a)
  when "int_repr"
    [a.to_s(n),Integer(a.to_s(n),n)]
  when "int_shift"
    [a<<n,a>>n,(a<<n)>>n]
  when "int_field"
    [a[n],a[n,3],a[n,0]]
  when "int_flags"
    [a&b,a^b,a|b,(a^b)^b]
  end

end
