module AddLayer
  def compute(x, log)
    log << :add
    super(x + 1, log)
  end
end

module DoubleLayer
  def compute(x, log)
    log << :double
    super(x * 2, log)
  end
end

class Layered
  prepend AddLayer
  prepend DoubleLayer
  def compute(x, log)
    log << :base
    yield x
  end
end

module SharedRoot
  def walk(n, log)
    log << :root
    n
  end
end

module LeftPath
  include SharedRoot
  def walk(n, log)
    log << :left
    super(n - 1, log)
  end
end

module RightPath
  include SharedRoot
  def walk(n, log)
    log << :right
    super(n * 2, log)
  end
end

class JoinedPath
  include LeftPath
  include RightPath
end

module ClassCounter
  def assign(n)
    @n = n
  end
  def amount
    @n
  end
end

class CounterRoot
  extend ClassCounter
  LIMIT = 8
end

module CounterScope
  LIMIT = 11
  class Counter < CounterRoot
    def values(n)
      [LIMIT + n, self.class.const_get(:LIMIT) + n, CounterScope::LIMIT + n]
    end
  end
end

module CopiedUtility
  def shift(n)
    n + 1
  end
  module_function :shift
  def shift(n)
    n - 1
  end
end

class UtilityCaller
  include CopiedUtility
  def run(n)
    shift(n)
  end
end

def run_request(fields)
  family, op = fields[0], fields[1]
  a, b = fields[2].to_i, fields[3].to_i
  log = []
  case family
  when "prepend_layers"
    [Layered.new.compute(a, log) { |v| log << :block; v - b }, log]
  when "include_diamond"
    [JoinedPath.new.walk(a + b, log), log, JoinedPath.ancestors.count(SharedRoot)]
  when "extended_class"
    CounterRoot.assign(a)
    CounterScope::Counter.assign(b)
    [CounterRoot.amount, CounterScope::Counter.amount, CounterScope::Counter.superclass == CounterRoot]
  when "lexical_constant"
    CounterScope::Counter.new.values(a - b)
  when "const_local"
    inherit = op == "inherit"
    seen = CounterScope::Counter.const_defined?(:LIMIT, inherit)
    begin
      [seen, CounterScope::Counter.const_get(:LIMIT, inherit) + a]
    rescue NameError => e
      [seen, e.name, b]
    end
  when "module_copy"
    [CopiedUtility.shift(a), UtilityCaller.new.run(b), CopiedUtility.private_instance_methods(false).include?(:shift)]
  end
end
