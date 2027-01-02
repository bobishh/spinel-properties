def forwarded_target(a, *tail, x: 0)
  [a, tail, x, block_given? ? yield(a + x) : nil]
end

def leading_relay(label, ...)
  [label, forwarded_target(...)]
end

def anonymous_relay(a, *, **, &)
  forwarded_target(a + 1, *, **, &)
end

class ForwardParent
  def args(a, x:)
    [a, x]
  end
  def apply(a)
    block_given? ? yield(a) : :absent
  end
end

class ForwardChild < ForwardParent
  def args(a, x:)
    a += 1
    x -= a
    super
  end

  def apply(a, op = "pass")
    case op
    when "hide" then super(a, &nil)
    when "replace" then super(a) { |v| v * 2 }
    else super(a)
    end
  end
end

class VirtualEndpoint
  private

  def hidden(a)
    a + 1
  end

  def respond_to_missing?(name, include_private = false)
    name == :virtual || super
  end

  def method_missing(name, *args, **kwargs, &block)
    return super unless name == :virtual
    [name, args, kwargs, block ? block.call(args[0]) : :absent]
  end
end

def run_request(fields)
  family, op = fields[0], fields[1]
  a, b = fields[2].to_i, fields[3].to_i
  case family
  when "leading_forward"
    if op == "full"
      leading_relay(:label, a, b, x: b) { |v| v * a }
    else
      leading_relay(:label, a)
    end
  when "anonymous_args"
    if op == "block"
      anonymous_relay(a, b, x: b) { |v| v * 2 }
    else
      anonymous_relay(a, b, a)
    end
  when "super_reassign"
    ForwardChild.new.args(a, x: b)
  when "super_block_mask"
    ForwardChild.new.apply(a, op) { |v| v + b }
  when "missing_dispatch"
    obj = VirtualEndpoint.new
    value = if op == "block"
              obj.virtual(a, b, x: b) { |v| v - b }
            else
              obj.virtual(a)
            end
    [obj.respond_to?(:virtual), value]
  when "send_arity"
    obj = VirtualEndpoint.new
    log = []
    begin
      answer = case op
               when "private" then obj.public_send(:hidden, (log << :arg; a))
               when "send" then obj.send(:hidden, (log << :arg; a))
               else obj.public_send(:absent, (log << :first; a), (log << :second; b))
               end
      [answer, log]
    rescue NoMethodError => e
      [e.name, e.args, e.receiver.equal?(obj), log]
    end
  end
end
