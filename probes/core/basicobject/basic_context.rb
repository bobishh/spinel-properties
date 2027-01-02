# targets: BasicObject#instance_eval
class EvalValue
  def initialize
    @value = 3
  end
end
x = EvalValue.new
n = 2
p [:block, x.instance_eval { |arg| [self.equal?(arg), @value += n] }]
p [:string, x.instance_eval("@value * 2", "value.rb", 10)]
begin
  x.instance_eval { raise "stop" }
rescue RuntimeError => e
  p [:reset, e.message, self.equal?(x), x.instance_eval { @value }]
end
