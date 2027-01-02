def run_request(f)
  fmt = f[1]
  case f[0]
  when "format_width"
    width = f[2].to_i
    precision = f[3].to_i
    n = f[4].to_i
    [encoded_result(sprintf(fmt, width, precision, n)),
     encoded_result(fmt % [width, precision, n])]
  when "format_named"
    data = {number: f[2].to_i, label: decode_string(f[3])}
    pattern = case fmt
              when "bare" then "%{label}=%{number}"
              when "padded" then "%<number>+06d %<label>.2s"
              when "unknown" then "%{missing}"
              else "%<number>d/%<number>x"
              end
    begin
      [encoded_result(format(pattern, data)), encoded_result(pattern % data)]
    rescue KeyError => e
      [e.class.name.to_sym, e.key]
    end
  when "format_order"
    encoded_result(sprintf(fmt, f[2].to_i, f[3].to_i))
  when "format_special"
    x = case f[2]
        when "inf" then Float::INFINITY
        when "negative" then -Float::INFINITY
        when "nan" then Float::NAN
        when "zero" then 0.0
        else -0.0
        end
    encoded_result(sprintf(fmt, x))
  when "format_character"
    encoded_result(sprintf(fmt, decode_value(f[2])))
  when "format_radix"
    encoded_result(sprintf(fmt, f[2].to_i))
  when "format_string"
    encoded_result(fmt % [f[2].to_i, decode_string(f[3])])
  end
end
