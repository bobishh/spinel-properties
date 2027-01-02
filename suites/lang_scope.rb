def make_counter(value)
  ->(by) { value += by }
end

def implicit_values(a, b)
  [a, b].map { [it, [a, b].map { it + 1 }] }
end

def explicit_values(a, b)
  it = a
  [a, b].map { it + b }
end

class ScopeHost
  @@amount = 0

  def initialize(n)
    @n = n
  end

  def amount
    @n
  end
end

class ScopeChild < ScopeHost
end

def run_request(fields)
  family, op = fields[0], fields[1]
  a, b = fields[2].to_i, fields[3].to_i
  case family
  when "block_locals"
    value = a
    readers = [a, b].map do |x; value|
      value = x
      -> { value += 1 }
    end
    [readers[0].call, readers[1].call, readers[0].call, value]
  when "argument_capture"
    left = make_counter(a)
    right = make_counter(b)
    [left.call(b), right.call(a), left.call(1), right.call(-1)]
  when "implicit_it"
    op == "local" ? explicit_values(a, b) : implicit_values(a, b)
  when "numbered_params"
    f = proc { [_2, _1] }
    [f.arity, f.call([a, b]), f.call(a)]
  when "lexical_self"
    obj = ScopeHost.new(a)
    local = b
    answer = obj.instance_exec(b) { |n| local += amount; [self.equal?(obj), amount, n, local] }
    [answer, local]
  when "class_variable"
    ScopeHost.class_variable_set(:@@amount, a)
    first = ScopeChild.class_variable_get(:@@amount)
    ScopeChild.class_variable_set(:@@amount, b)
    [first, ScopeHost.class_variable_get(:@@amount)]
  end
end
