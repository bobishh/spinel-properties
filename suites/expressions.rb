class RenderPart
  def initialize(x, fail_now, log)
    @x, @fail_now, @log = x, fail_now, log
  end
  def to_s
    @log << @x
    raise ArgumentError if @fail_now
    @x.to_s
  end
end

def trace(family, op, a, b, k)
  log = []
  case family
  when "interpolation"
    left = RenderPart.new(a, op == "raises", log)
    right = op == "nil" ? nil : RenderPart.new(b, false, log)
    begin
      text = "#{left}/#{right}"
      [text.bytes, text.encoding.name, log]
    rescue ArgumentError
      [:invalid, log]
    end
  when "hash_spread"
    source = {x: a, other: k}
    begin
      h = case op
          when "before" then {x: (log << :x; b), **source}
          when "after" then {**source, x: (log << :x; b)}
          when "bad" then {**(log << :source; nil), x: (log << :x; a)}
          end
      [h.keys, h.values, log]
    rescue TypeError
      [:invalid, log]
    end
  when "defined_read"
    case op
    when "ivar" then [defined?(@missing_value)]
    when "constant" then [defined?(RenderPart), defined?(AbsentPart)]
    when "method" then [defined?((log << a; b).abs), log]
    end
  when "conditional_loop"
    i = 0
    n = k % 5
    answer = case op
             when "while", "break"
               while (log << :test; i < n)
                 log << i
                 i += 1
                 break b if op == "break" && i == 2
               end
             when "until"
               until (log << :test; i >= n)
                 log << i
                 i += 1
               end
             when "post"
               begin
                 log << i
                 i += 1
               end while (log << :test; i < n)
             end
    [i, answer, log]
  when "for_scope"
    values = op == "empty" ? [] : [a, b]
    x = k
    if op == "each"
      values.each { |x| log << x }
    else
      for x in values
        log << x
        break if op == "break"
      end
    end
    [x, log]
  end
end
