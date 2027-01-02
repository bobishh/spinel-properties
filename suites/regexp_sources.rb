def trace(family, op, a, b, k)
  if family == "regexp_bytes"
    source = ["a", "é", "\xff", "\x80", "\\xFF", "\0", "空", ""][k]
    flags = op == "fixed" ? 16 : op == "none" ? 32 : 0
    pattern = Regexp.new(op == "utf8" ? source : source.b, flags)
  else
    pattern = case op
              when "ascii" then /a/
              when "u" then /a/u
              when "n" then /a/n
              when "e" then /a/e
              when "s" then /a/s
              when "escape" then /\xFF/n
              when "unicode" then /\u00E9/
              when "literal" then /é/
              end
  end
  [pattern.encoding.name, pattern.source.encoding.name, pattern.source.bytes,
   pattern.options, pattern.fixed_encoding?]
rescue StandardError => error
  [error.class.name]
end
