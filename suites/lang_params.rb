def post_slot(head, middle = :absent, *rest, tail)
  [head, middle, rest, tail]
end

def unpack_slot((head, (x, y), *tail), next_value = head)
  [head, x, y, tail, next_value]
end

def ordered_options(x:, **rest)
  [x, rest.keys, rest.values]
end

def positional_only(arg, **nil)
  arg
end

def dependent(log, a, b = (log << :b; a + 1), c: (log << :c; b + 1), d: (log << :d; c + a))
  [a, b, c, d]
end

class KeySource
  def initialize(log, value)
    @log = log
    @value = value
  end

  def to_hash
    @log << :convert
    @value
  end
end

def run_request(fields)
  family, op = fields[0], fields[1]
  a, b = fields[2].to_i, fields[3].to_i
  log = []
  case family
  when "post_boundary"
    tail = case op
           when "empty" then []
           when "one" then [a]
           when "two" then [b, a]
           else [a, b, a + b, a - b]
           end
    post_slot(a, *tail)
  when "nested_formal"
    case op
    when "short" then unpack_slot([a, [b]])
    when "long" then unpack_slot([a, [b, a, b], a + b], b)
    else unpack_slot([a, b])
    end
  when "keyword_order"
    opts = op == "overlap" ? {x: a, y: b} : {y: a, z: b}
    out = ordered_options(**(log << :first; opts), x: (log << :explicit; b),
                          **(log << :last; {y: a + b}))
    [out, log]
  when "reject_keywords"
    case op
    when "positional" then positional_only({x: a, y: b})
    when "empty" then positional_only(a, **{})
    else positional_only(a, x: b)
    end
  when "dependent_defaults"
    out = case op
          when "omit" then dependent(log, a)
          when "middle" then dependent(log, a, b)
          when "keyword" then dependent(log, a, c: b)
          else dependent(log, a, d: b)
          end
    [out, log]
  when "keyword_cast"
    source = KeySource.new(log, op == "ok" ? {x: a, y: b} : b)
    begin
      [ordered_options(**source), log]
    rescue TypeError
      [:type, log]
    end
  end
end
