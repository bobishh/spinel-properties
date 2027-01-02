class BoundParent
  attr_accessor :value

  def initialize(value)
    @value = value
  end

  def plus(n)
    @value + n
  end

  alias shifted plus

  def mixed(x, *tail, y: 1)
    [x, tail, y + @value]
  end

  private

  def hidden(n)
    @value - n
  end
end

class BoundChild < BoundParent
  def plus(n)
    super(n) * 2
  end
end

def run_request(fields)
  family, op = fields[0], fields[1]
  a, b = fields[2].to_i, fields[3].to_i
  obj = BoundChild.new(a)
  case family
  when "unbound_apply"
    m = BoundParent.new(b).method(:plus).unbind
    target = op == "wrong" ? Object.new : obj
    op == "bind" ? m.bind(target).call(a) : m.bind_call(target, a)
  when "method_origin"
    m = op == "alias" ? obj.method(:shifted) : obj.method(:plus)
    [m.name, m.original_name, m.owner.name.to_sym, m.call(b)]
  when "method_parent"
    m = obj.method(:plus)
    parent = m.super_method
    [m.call(b), parent.call(b), parent.receiver.equal?(obj), parent.super_method.nil?]
  when "method_signature"
    m = obj.method(:mixed)
    answer = op == "rest" ? m.call(a, b, a, y: b) : m.call(b)
    [m.arity, m.parameters, answer]
  when "method_block"
    m = obj.method(:plus).to_proc
    before = [a, b].map(&m)
    obj.value = b
    [before, [a, b].map(&m)]
  when "public_lookup"
    case op
    when "private" then obj.public_method(:hidden).call(b)
    when "bound" then obj.method(:hidden).call(b)
    else obj.public_method(:plus).call(b)
    end
  end
end
