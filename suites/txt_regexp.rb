def run_request(f)
  op = f[1]
  case f[0]
  when "regexp_flags"
    pat = Regexp.new(op, f[2].to_i)
    return [pat.options, pat.casefold?, pat.fixed_encoding?, encoded_result(pat.source)]
  when "regexp_compare"
    left = Regexp.new(f[2])
    right = case op
            when "flags" then Regexp.new(f[2], Regexp::IGNORECASE)
            when "source" then Regexp.new(f[2] + "!")
            else Regexp.new(f[2].dup)
            end
    return [left == right, left.eql?(right), (!left.eql?(right) || left.hash == right.hash), {left => 1}.key?(right)]
  end
  text = decode_string(f[2])
  case f[0]
  when "regexp_union"
    pat = Regexp.union(op, /A[0-9]?/i)
    match = pat.match(text)
    match && [match.offset(0), encoded_result(match.to_s)]
  when "regexp_predicate"
    pat = op == "case" ? /(a)/i : /(a)/
    /(old)/.match("old")
    matched = pat.match?(text, f[3].to_i)
    before = Regexp.last_match(1)
    [matched, before, pat === text, Regexp.last_match(1)]
  when "regexp_window"
    /(old)/.match("old")
    pos = f[3].to_i
    result = begin
      op == "forward" ? text.byteindex(/(a|é)/, pos) : text.byterindex(/(a|é)/, pos)
    rescue StandardError => e
      e.class.name.to_sym
    end
    [result, Regexp.last_match(1)]
  when "regexp_scan"
    pat = op == "empty" ? /()/ : op == "look" ? /(?=(a))/ : /(a)(1)?/
    log = []
    text.scan(pat) { |capture| log << [capture, Regexp.last_match(1)] }
    [log, Regexp.last_match(0)]
  when "regexp_replace"
    log = []
    if op == "all"
      changed = text.gsub!(/(a)(1)?/) { |v| log << [v, Regexp.last_match(2)]; "!" }
    else
      changed = text.sub!(/(a)(1)?/) { |v| log << [v, Regexp.last_match(2)]; "!" }
    end
    [changed.equal?(text), encoded_result(text), log, Regexp.last_match(1)]
  end
end
