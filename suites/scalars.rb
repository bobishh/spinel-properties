def trace(family, op, a, b, k)
  case family
  when "float_bits"
    bits = case op
           when "positive" then 0
           when "negative" then -(1 << 63)
           when "subnormal" then a.abs + 1
           when "normal" then (1023 << 52) + b
           end
    x = [bits].pack("q>").unpack1("G")
    ratio = a.to_f / x
    [ratio.nan?, ratio.infinite?, ratio.finite? ? [ratio].pack("G").bytes : []]
  when "rng_relation"
    # The engines may choose different random streams. Compare their laws.
    first = Random.new(a)
    first.rand(127) if op == "copy"
    second = op == "copy" ? first.dup : Random.new(a)
    if op == "empty"
      begin
        first.rand(0...0)
        [:accepted]
      rescue ArgumentError
        [:invalid]
      end
    else
      width = op == "unit" ? 1 : k + 1
      left = Array.new(4) { first.rand(b...(b + width)) }
      right = Array.new(4) { second.rand(b...(b + width)) }
      [left == right, left.all? { |v| v >= b && v < b + width }]
    end
  end
end
