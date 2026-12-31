def trace(family, op, a, b, k)
  case family
  when "integer_text"
    base = [2, 8, 10, 16][k % 4]
    str = case op
          when "decimal" then a.to_s
          when "radix" then a.to_s(base)
          when "inspect" then a.inspect(base)
          end
    [str.bytes, str.encoding.name, str.ascii_only?]
  when "quoted_bytes"
    raw = ["a.", "\xff", "é?", "\0\n", "x#{a}", "\xc3", "\\", " ".dup][k].dup
    raw.force_encoding("ASCII-8BIT") if op == "binary"
    escaped = op == "quote" ? Regexp.quote(raw) : Regexp.escape(raw)
    snapshot = [escaped.bytes, escaped.encoding.name, escaped.valid_encoding?, escaped.ascii_only?]
    escaped << "x"
    [*snapshot, raw.bytes, raw.encoding.name]
  when "complemented_bytes"
    text = k.even? ? +"abb" : "#{a}bb"
    source = case op
             when "control" then "b"
             when "wide" then "^Ā"
             else "^a"
             end
    replacement = ["é", "Ā", "😀", "a", "yé", "", "#{b}x", "ÿ"][k]
    result = op == "squeeze" ? text.tr_s!(source, replacement) : text.tr!(source, replacement)
    [result.nil?, text.bytes, text.encoding.name, text.valid_encoding?, text.ascii_only?]
  when "scrub_callback"
    text = ("a" * (k + 1)) + "\xffb"
    calls = 0
    result = begin
      text.scrub do
        calls += 1
        text.replace("a") if op == "replace"
        text << "!" if op == "append"
        op == "invalid" ? "\x80" : b.to_s
      end.bytes
    rescue StandardError => e
      e.class.name.to_sym
    end
    [result, text.bytes, calls]
  end
end
