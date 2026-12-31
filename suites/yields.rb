def yield_shape(op, shape, a, b)
  # Keep two different yields in one walk. A single Array and two
  # separate arguments must remain distinguishable by the block.
  e = Enumerator.new do |y|
    y.yield(:start)
    case shape
    when "empty" then y.yield
    when "one" then y.yield(a)
    when "array" then y.yield([a, b])
    when "many" then y.yield(a, b)
    end
  end
  case op
  when "map" then e.map { |x| x }
  when "find"
    target = case shape
             when "empty" then nil
             when "one" then a
             else [a, b]
             end
    e.find { |x| x == target }
  when "find_index"
    target = case shape
             when "empty" then nil
             when "array" then [a, b]
             else a
             end
    e.find_index { |x| x == target }
  when "with_index"
    seen = []
    e.with_index { |x, i| seen << [x, i] }
    seen
  when "each"
    seen = []
    e.each { |*args| seen << args }
    seen
  end
end

def yield_reply(op, a, b, offset)
  log = []
  e = Enumerator.new do |y|
    begin
      [y.yield(a), y.yield(b)]
    ensure
      log << :ensure
    end
  end
  result = case op
           when "each" then e.each { |x| x * 100 }
           when "each_with_index" then e.each_with_index { |x, i| x * 100 + i }
           when "with_index", "break"
             e.with_index(offset) do |x, i|
               break [:break, x, i] if op == "break" && i == offset + 1
               x * 100 + i
             end
           end
  [result, log]
end

def run_request(f)
  case f[0]
  when "yield_shape" then yield_shape(f[1], f[2], f[3].to_i, f[4].to_i)
  when "yield_reply" then yield_reply(f[1], f[2].to_i, f[3].to_i, f[4].to_i)
  end
end
