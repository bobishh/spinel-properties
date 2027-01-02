# targets: Kernel#tap Kernel#then Kernel#yield_self Kernel.loop
x = Object.new
p [:tap, x.tap { nil }.equal?(x), x.tap { break false }]
p [:then, x.then { nil }, x.yield_self { |itself| itself.equal?(x) }, x.then.first.equal?(x), x.yield_self.first.equal?(x)]
n = 0
value = Kernel.loop do
  n += 1
  break :done if n >= 3
end
p [:loop, value, n]
begin
  x.tap
rescue LocalJumpError => e
  p [:missing, e.class]
end
