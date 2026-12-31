def trace(family, op, a, b, k)
  case family
  when "descending_member"
    first = (110 + a.abs % 13).chr
    last = (97 + b.abs % 13).chr
    member = case op
             when "binary" then last.b
             when "long" then last + last
             else k.even? ? last : first
             end
    range = op == "exclusive" ? (first...last) : (first..last)
    boxed = [range, 1][ARGV.size]
    [boxed.include?(member), range.member?(member), range.cover?(member)]
  when "hex_boundary"
    sign = k.even? ? "-" : "+"
    digits = (a.abs + 1).to_s(16)
    text = case op
           when "subnormal" then "#{sign}0X#{digits}p-#{1074 + b % 3}"
           when "tie" then "#{sign}0x1.00000000000008#{digits}p#{b}"
           when "max" then "#{sign}0x1.fffffffffffffp#{1023 + b % 2}"
           when "nul" then "#{sign}0x#{digits}\0p#{b}"
           when "unsigned" then "0x#{digits}p#{b}"
           when "separator" then " #{sign}0x1_#{digits}.0_0p1_#{k}"
           end
    [text.to_f].pack("G").bytes
  when "clamp_pair"
    edge = (1 << 53) + 1 + a * 2
    if op == "upper"
      top = 0.5..edge
      high = edge + k + 1
      [top.end, high.clamp(top), high.clamp(0.5..edge)]
    else
      low = op == "negative" ? -edge : edge
      bottom = low..(low + 512.0)
      x = low - k - 1
      [bottom.begin, x.clamp(bottom), x.clamp(low..(low + 512.0))]
    end
  end
end
