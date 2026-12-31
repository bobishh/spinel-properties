class TraceName
  def initialize(log)
    @log = log
  end

  def to_str
    @log << :convert
    "each"
  end
end

def trace(family, op, a, b, k)
  log = []
  case family
  when "indexed_hash"
    h = {0 => a, 1 => b}
    case op
    when "one" then h.each.with_index { |pair| h[1] = a + 1; log << pair }
    when "two" then h.each.with_index(k) { |pair, i| h[1] = a + 1; log << [pair, i] }
    when "rest" then h.each.with_index { |*args| h[1] = a + 1; log << args }
    when "pair" then h.each_pair.with_index { |*args| h[1] = a + 1; log << args }
    end
    log
  when "named_cursor"
    text = +"each"
    name = case op
           when "convert" then TraceName.new(log)
           when "mutable" then text
           when "invalid" then k
           else :each
           end
    seen = []
    begin
      e = [a, b].enum_for((log << :name; name))
      text.replace("missing")
      e.with_index(k) { |*args| seen << args }
      [log, seen, e.next]
    rescue StandardError => error
      [log, seen, error.class.name.to_sym]
    end
  end
end
