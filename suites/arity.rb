# frozen_string_literal: true
# Loading Set adds Set#<< and changes how Spinel dispatches boxed calls.
# Statement calls on the same receiver exercise the boxed arity guard
# separately from the value-producing case expression below.
def successive_arity(index, a, b)
  receiver = [+"ab", 1][index]
  log = []
  begin
    receiver.<<((log << a; a), (log << b; b)) { 1 }
  rescue StandardError => e
    log << e.class.name.to_sym
  end
  begin
    receiver.<<((log << b; b), (log << a; raise "argument"; a))
  rescue StandardError => e
    log << e.class.name.to_sym
  end
  log
end

def call_arity(op, index, a, b)
  return successive_arity(index, a, b) if op == "successive"
  receiver = [+"abc", a][index]
  other = [+"ab", {a => b}][index]
  log = []
  result = begin
    case op
    when "raise" then receiver.<<((log << :first; a), (log << :second; raise "argument"; b))
    when "append" then receiver.<<((log << :first; a), (log << :second; b)) { 1 }
    when "count" then other.count((log << :first; a), (log << :second; b))
    end
  rescue StandardError => e
    e.class.name.to_sym
  end
  [result, log]
end

def run_request(f)
  call_arity(f[1], f[2].to_i, f[3].to_i, f[4].to_i)
end

# The only results are integers, symbols and arrays of them.
def result_value(value) = value
