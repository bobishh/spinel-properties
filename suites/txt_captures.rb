def run_request(f)
  op = f[1]
  s = decode_string(f[2]) + f[3] + "!"
  if f[0] == "capture_names"
    m = op == "first" ? /(?<v>a)?(?<v>b)?/.match(f[3]) : /(?<v>a)|(?<v>b)/.match(f[3])
    return [m.names, m.named_captures, m[:v], m["v"]]
  end
  pattern = /(?<letter>[ab]+)(?<digits>[0-9]+)?(?<empty>)/
  m = pattern.match(s)
  case f[0]
  when "capture_span"
    k = op.to_sym
    [m.offset(k), m.byteoffset(k), m.bytebegin(k), m.byteend(k)]
  when "capture_length"
    k = op.to_sym
    [m.match(k), m.match_length(k)]
  when "capture_project"
    keys = case op
           when "all" then nil
           when "one" then [:letter]
           when "optional" then [:digits, :empty]
           else [:letter, :missing]
           end
    [m.deconstruct, m.deconstruct_keys(keys)]
  when "capture_equal"
    pair = s + s
    left = pattern.match(pair)
    right = case op
            when "same" then pattern.match(pair.dup)
            when "other" then /([ab]+)/.match(pair)
            else pattern.match(pair, s.length)
            end
    [left == right, left.eql?(right), (!left.eql?(right) || left.hash == right.hash)]
  when "capture_source"
    case op
    when "append" then s << "x"
    when "clear" then s.clear
    else s.replace("foo")
    end
    /oo/.match("foo")
    [encoded_result(m.string), m.string.frozen?, m.pre_match, m.post_match,
     m.regexp.source, m.to_a]
  end
end
