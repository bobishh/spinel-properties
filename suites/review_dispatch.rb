#: (Hash[String, Integer]?) -> Hash[String, Integer]?
def review_names(names) = names

def trace(family, op, a, b, k)
  log = []
  case family
  when "queue_sequence"
    q = Queue.new
    # Leave a spare item even if a compiler treats pop(2) as Array#pop.
    q << a << b << a << b
    receiver = [q, [a, b]][op == "queue" ? 0 : 1]
    begin
      log << receiver.pop(k % 3)
      log << receiver.shift(1)
      log << receiver.pop(-1)
    rescue StandardError => e
      log << e.class.name.to_sym
    end
    [log, receiver.size]
  when "slice_effects"
    text = [+"abc", 1][ARGV.size]
    index = [a % 5, :other][ARGV.size]
    result = begin
      text.slice!((log << :index; index), (log << :length
        text << "!" if op == "mutate"
        raise "length" if op == "raise"
        case op
        when "float" then b + 0.5
        when "invalid" then [b]
        else b
        end))
    rescue StandardError => e
      e.class.name.to_sym
    end
    [result, text, log]
  when "captured_key"
    h = review_names(op == "nil_receiver" ? nil : {"ok" => a})
    key = nil
    1.times { key = "ok" if op == "change" }
    1.times { |key| log << key } if op == "shadow"
    value = begin
      h.fetch(key) { |*args| log << args; b }
    rescue StandardError => e
      e.class.name.to_sym
    end
    [value, log]
  end
end
