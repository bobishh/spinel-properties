# targets: Kernel#send BasicObject#__send__ Kernel.block_given? Kernel.iterator?
class ForwardReceiver
  private
  def combine(first, *rest, sign: 1)
    x = sign * (first + rest.sum)
    [Kernel.block_given?, Kernel.iterator?, block_given? ? yield(x) : x]
  end
end
r = ForwardReceiver.new
p [:none, r.send(:combine, 2)]
p [:block, r.__send__("combine", *[1, 3], sign: -1) { |x| x * 2 }]
begin
  r.public_send(:combine, 1)
rescue NoMethodError => e
  p [:visibility, e.class, e.name]
end
