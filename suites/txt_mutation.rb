def edit_result(result, text)
  [result.nil?, result.equal?(text), encoded_result(text)]
end

def run_request(f)
  op = f[1]
  s = decode_string(f[2])
  case f[0]
  when "edit_insert"
    begin
      edit_result(s.insert(op.to_i, decode_string(f[3])), s)
    rescue StandardError => e
      [e.class.name.to_sym, encoded_result(s)]
    end
  when "edit_prefix"
    part = decode_string(f[3])
    first = op == "prefix" ? s.delete_prefix!(part) : s.delete_suffix!(part)
    before = edit_result(first, s)
    second = op == "prefix" ? s.delete_suffix!(part) : s.delete_prefix!(part)
    [before, edit_result(second, s)]
  when "edit_ending"
    s << decode_string(f[3])
    first = case op
            when "default" then s.chomp!
            when "paragraph" then s.chomp!("")
            else s.chomp!("x")
            end
    before = edit_result(first, s)
    [before, edit_result(s.chop!, s)]
  when "edit_capture"
    result = begin
      s[/(a)(b)?/, op.to_i] = decode_string(f[3])
      :ok
    rescue StandardError => e
      e.class.name.to_sym
    end
    [result, encoded_result(s), Regexp.last_match(0)]
  when "edit_succ"
    s << f[3]
    edit_result(op == "succ" ? s.succ! : s.next!, s)
  when "edit_charset"
    set = op == "negate" ? "^a" : op == "range" ? "a-z" : "aé1"
    before = edit_result(s.delete!(set, "^b"), s)
    [before, edit_result(s.squeeze!("^1", "^x"), s)]
  when "edit_reverse"
    s = s.b if op == "binary"
    first = edit_result(s.reverse!, s)
    [first, encoded_result(s.reverse)]
  end
end
