# targets: BasicObject#__send__ Kernel#send Proc#call Proc#[] Proc#yield Proc#===
def saved_callback(seed, events)
  ->(x, *xs, step: 1, &block) do
    events << [x, xs, step, !block.nil?]
    value = seed + x + xs.sum * step
    block ? block.call(value) : value
  ensure
    events << :called
  end
ensure
  events << :saved
end
events = []
f = saved_callback(10, events)
args = [1, 2, 3]
p [:direct, f.call(*args, step: 2) { |n| n + 1 }]
p [:send, f.send(:call, *args, step: 2) { |n| n + 1 }]
p [:dynamic, f.__send__("call", *args, step: 2)]
p [:aliases, f[2], f.yield(3), f === 4]
begin
  f.send(:call)
rescue ArgumentError => e
  p [:arity, e.class]
end
begin
  f.__send__(:call, 0) { raise "boom" }
rescue RuntimeError => e
  p [:error, e.message, events]
end
