# targets: Module#instance_method UnboundMethod#name UnboundMethod#original_name UnboundMethod#owner UnboundMethod#super_method UnboundMethod#parameters UnboundMethod#arity
class LookupParent
  def token(x)
    [x]
  end
end
class LookupChild < LookupParent
  def token(x, *tail, code:, extra: nil, &block)
    [super(x), tail, code, extra, block_given?]
  end
  alias read token
end
m = LookupChild.instance_method(:read)
[m, m.super_method].each do |item|
  p [:method, item.name, item.original_name, item.owner, item.parameters, item.arity]
end
p [:end, m.super_method.super_method]
p [:bound, m.bind(LookupChild.new).call(1, 2, 3, code: 4)]
begin
  m.bind(LookupParent.new)
rescue TypeError => e
  p [:wrong_receiver, e.class]
end
