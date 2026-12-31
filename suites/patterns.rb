class Breakdown
  def initialize(a, b, log)
    @a, @b, @log = a, b, log
  end
  def deconstruct
    @log << :array
    [@a, @b]
  end
  def deconstruct_keys(keys)
    @log << (keys.nil? ? :all : :selected)
    {x: @a, y: @b}
  end
end

def trace(family, op, a, b, k)
  log = []
  case family
  when "hash_match"
    h = k.even? ? {x: a} : {x: a, y: b}
    case op
    when "required" then (h in {x:, y:}) ? [x, y] : [:miss]
    when "exact" then (h in {x:, **nil}) ? [x] : [:miss]
    when "remainder" then (h in {x:, **rest}) ? [x, rest.keys, rest.values] : [:miss]
    end
  when "pin_match"
    case op
    when "pair" then [([a, b] in [^a, ^a])]
    when "head" then [([b, k] in [^a, *])]
    when "nested" then [({x: [a, k]} in {x: [^b, *]})]
    end
  when "match_protocol"
    d = Breakdown.new(a, b, log)
    answer = case op
             when "positional" then (d in [x, y]) ? [x, y] : [:miss]
             when "keys" then (d in {x:}) ? [x] : [:miss]
             when "rest" then (d in {x:, **tail}) ? [x, tail.values] : [:miss]
             end
    [answer, log]
  when "branch_value"
    value = case op
            when "nil" then nil
            when "false" then false
            when "number" then a
            when "text" then b.to_s
            end
    [value.class.name.to_sym, value ? :truthy : :falsey, value&.to_s]
  when "case_sequence"
    x = case op
        when "first" then a
        when "middle" then a + k + 1
        when "last" then b
        when "missing" then a + 1000
        end
    choice = case x
             when (log << :one; a) then :first
             when (log << :range; (a + 1)..(a + k + 1)) then :middle
             when (log << :two; b) then :last
             else :missing
             end
    [choice, log]
  end
end
