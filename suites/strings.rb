def trace(family, op, a, b, k)
  text = "é" * (k % 3 + 1) + a.to_s + "🙂" + b.to_s
  case family
  when "match_state"
    /(-?\d+)(🙂)/ =~ text
    before = [$1, $2]
    case op
    when "nested" then text.gsub(/\d/) { |c| /(.)/ =~ c; c }
    when "failed" then /x/ =~ text
    when "scan" then text.scan(/(-?\d+)/) { |s| /x/ =~ s[0] }
    end
    [before, $1, $2, $&]
  when "match_captures"
    m = /(-?\d+)(🙂)(x)?/.match(text)
    case op
    when "offset" then [m.offset(1), m.offset(2), m.offset(3)]
    when "byteoffset" then [m.byteoffset(1), m.byteoffset(2), m.byteoffset(3)]
    when "values" then m.values_at(2, 1, -1, 4)
    end
  when "splice_bytes"
    s = +text
    other = s
    result = begin
      case op
      when "replace" then s.bytesplice(0, 2, b.to_s)
      when "insert" then s.bytesplice(2, 0, "λ")
      when "negative" then s.bytesplice(-1, 1, a.to_s)
      when "invalid" then s.bytesplice(1, k, "x")
      end
      :ok
    rescue StandardError => e
      e.class.name.to_sym
    end
    [result, other.bytes, other.valid_encoding?]
  when "symbol_text"
    symbol = text.to_sym
    case op
    when "suffix" then [symbol.end_with?(b.to_s), symbol.length]
    when "prefix" then [symbol.start_with?("é"), symbol.name.frozen?]
    when "slice" then [symbol[k - 3, 2], symbol[-1]]
    end
  when "normalization"
    s = ["é", "e\u0301", "ﬀ", "①", "Ǻ", "Å\u0301", "가", "가"][k] + a.to_s
    form = op.to_sym
    [s.unicode_normalized?(form), s.unicode_normalize(form).bytes]
  end
end
