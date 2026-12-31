class Ledger
  attr_accessor :data
  def absent
    @data.nil?
  end
  def access(op, other)
    case op
    when "self" then self.secret
    when "other" then other.secret
    when "protected" then other.shared
    when "public" then other.public_send(:secret)
    end
  end
  private
  def secret = 17
  protected
  def shared = 19
end

class ChildLedger < Ledger
end

def invoke(x, log, by_call, &block)
  log << block_given?
  by_call ? block.call(x) : yield(x)
end

def cells(n)
  [-> { n }, ->(x) { n += x }]
end

def trace(family, op, a, b, k)
  log = []
  answer = begin
    case family
    when "yield_route"
      case op
      when "yield" then invoke(a, log, false) { |x| x + b }
      when "call" then invoke(a, log, true) { |x| x + b }
      when "none" then invoke(a, log, false)
      when "nil" then invoke(a, log, false, &nil)
      end
    when "closure_pair"
      first, change = cells(a)
      second, update = cells(b)
      change.call(k) if op == "left" || op == "alternate"
      update.call(-k) if op == "right" || op == "alternate"
      [first.call, second.call]
    when "state_scope"
      parent = Ledger.new
      child = ChildLedger.new
      log << parent.absent << child.absent
      parent.data = [a]
      child.data = parent.data unless op == "untouched"
      parent.data << b
      child.data = [k] if op == "replace"
      [parent.data, child.data, parent.data.equal?(child.data)]
    when "safe_writer"
      receiver = case op
                 when "nil" then nil
                 when "false" then false
                 else Ledger.new
                 end
      (log << :receiver; receiver)&.data = (log << :rhs; raise "rhs" if op == "raises"; [a, b])
    when "visibility"
      Ledger.new.access(op, ChildLedger.new)
    end
  rescue StandardError => e
    e.class.name.to_sym
  end
  [answer, log]
end
