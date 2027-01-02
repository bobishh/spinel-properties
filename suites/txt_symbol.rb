def run_request(f)
  op = f[1]
  s = decode_string(f[2])
  case f[0]
  when "symbol_identity"
    sym = s.to_sym
    copy = sym.id2name
    copy << "x"
    [sym.name.frozen?, sym.name.equal?(sym.name), sym.to_s.frozen?,
     encoded_result(copy), sym.name.bytes, sym.encoding.name.to_sym]
  when "symbol_order"
    left = decode_string(op).to_sym
    right = s.to_sym
    [left <=> right, right <=> left, left.casecmp(right), left.casecmp?(right)]
  when "symbol_case"
    sym = s.to_sym
    result = case op
             when "upper" then sym.upcase
             when "lower" then sym.downcase
             when "title" then sym.capitalize
             when "swap" then sym.swapcase
             else sym.upcase(:ascii)
             end
    [result.class.name.to_sym, encoded_result(result.to_s)]
  when "symbol_carry"
    sym = (s + op).to_sym
    [encoded_result(sym.next.to_s), sym.succ.equal?(sym.next)]
  when "symbol_match"
    sym = s.to_sym
    /(old)/.match("old")
    value = case op
            when "match" then sym.match(/([a-z])/i, f[3].to_i)&.to_a
            when "predicate" then sym.match?(/([a-z])/i, f[3].to_i)
            else sym =~ /([a-z])/i
            end
    [value, Regexp.last_match(1)]
  when "symbol_slice"
    sym = s.to_sym
    i = f[3].to_i
    part = case op
           when "index" then sym[i]
           when "range" then sym.slice(i..-1)
           else sym.slice(/(a)(.)?/, i)
           end
    part && encoded_result(part)
  when "txt_symbol_proc"
    method = op == "plus" ? :+ : op == "upper" ? :upcase : :slice
    fun = method.to_proc
    value = begin
      case op
      when "missing" then fun.call
      when "plus" then fun.call(s, "!")
      when "upper" then fun.call(s)
      else fun.call(s, f[3].to_i, 2)
      end
    rescue StandardError => e
      e.class.name.to_sym
    end
    [fun.arity, fun.lambda?, value]
  end
end
