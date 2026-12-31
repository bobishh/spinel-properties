def rounded(value, op, places)
  case op
  when "round" then value.round(places)
  when "ceil" then value.ceil(places)
  when "floor" then value.floor(places)
  when "truncate" then value.truncate(places)
  end
end

def trace(family, op, a, b, k)
  case family
  when "round_places"
    [rounded(a * 100 + b, op, k - 5)]
  when "rational_round"
    r = rounded(Rational(a, b.abs + 1), op, k - 4)
    [r.class.name.to_sym, r.numerator, r.denominator]
  when "signed_zero"
    x = case op
        when "positive" then 0.0
        when "negative" then -0.0
        when "tiny" then Float::MIN * (a < 0 ? -1.0 : 1.0)
        end
    [x * a, x / (b.abs + 1), -x, x.abs].pack("G*").bytes
  when "float_special"
    x = case op
        when "infinity" then Float::INFINITY
        when "nan" then Float::NAN
        when "subnormal" then Float::MIN / (k + 2)
        when "max" then Float::MAX
        end
    y = x * a
    [y.finite?, y.infinite?, y.nan?, y <=> b, y.zero?]
  when "step_size"
    d = k + 1
    seq = case op
          when "ascending" then a.step(b, d)
          when "descending" then a.step(b, -d)
          when "exclusive" then (a...b).step(d)
          end
    [seq.size, seq.first(4)]
  end
end
