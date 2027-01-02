class Parts
  def initialize(a, b, log, bad)
    @a = a
    @b = b
    @log = log
    @bad = bad
  end

  def deconstruct
    @log << :array
    @bad ? @a : [@a, @b]
  end

  def deconstruct_keys(keys)
    @log << keys
    @bad ? @b : {x: @a, y: @b}
  end
end

def run_request(fields)
  family, op = fields[0], fields[1]
  a, b = fields[2].to_i, fields[3].to_i
  log = []
  case family
  when "pattern_alias"
    pair = [a, b]
    case [pair, a]
    in [[x, y] => both, z]
      [both.equal?(pair), x, y, z]
    end
  when "pattern_or"
    case [op.to_sym, a, b]
    in [(:left | :right) => side, *tail]
      [side, tail]
    else
      :miss
    end
  when "pattern_error"
    inner = op == "hit" ? {x: a, y: b} : {x: a}
    begin
      {point: inner} => {point: {x:, y:}}
      [x, y]
    rescue NoMatchingPatternKeyError => e
      [e.key, e.matchee.equal?(inner), e.matchee]
    end
  when "pattern_protocol_bad"
    obj = Parts.new(a, b, log, op == "bad_array" || op == "bad_keys")
    begin
      ok = if op == "array" || op == "bad_array"
             (obj in [^a, ^b])
           else
             (obj in {x: ^a})
           end
      [ok, log]
    rescue TypeError
      [:type, log]
    end
  when "pattern_guard_leak"
    bound = :initial
    result = case [a, b]
             in [bound, Integer] if bound > b then :selected
             else :rejected
             end
    [result, bound]
  when "pattern_class"
    obj = Parts.new(a, b, log, false)
    answer = case obj
             in Array[x, y] then :wrong
             in Parts[x, y] then [x, y]
             else :miss
             end
    [answer, log]
  end
end
