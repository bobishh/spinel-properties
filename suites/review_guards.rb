# Keep the nil and Integer calls together so each left operand is optional.
def fallback(n, offset) = n || (2**64 + offset)
# A computed large right operand can take the boxed path in promote mode. Keep this literal.
def guarded(n) = n && 2**64

def trace(family, op, a, b, k)
  case family
  when "optional_bigint"
    case op
    when "or" then [fallback(0, a), fallback(nil, k)]
    when "and" then [guarded(a.negative? ? -1 : 0), guarded(nil)]
    end
  when "transform_receiver"
    receiver = [{a => b}, nil, [a, b], b, b.to_s][k % 5]
    log = []
    begin
      case op
      when "keys" then receiver.transform_keys! { |key| log << key; key + 1 }
      when "values" then receiver.transform_values! { |value| log << value; value + 1 }
      end
      [:ok, log, receiver]
    rescue NoMethodError => error
      [error.name, log, error.receiver]
    end
  end
end
