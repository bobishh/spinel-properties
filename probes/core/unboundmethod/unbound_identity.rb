# targets: UnboundMethod#== UnboundMethod#clone UnboundMethod#dup UnboundMethod#eql? UnboundMethod#hash
class UnboundSource
  def first
    1
  end
  alias second first
  def third
    1
  end
end
m = UnboundSource.instance_method(:first)
m.freeze
[m, m.clone, m.dup, UnboundSource.instance_method(:second), UnboundSource.instance_method(:third)].each do |other|
  p [:copy, m.equal?(other), m == other, m.eql?(other), other.frozen?]
  p [:hash, m.hash == other.hash] if m.eql?(other)
end
p [:bound, m == m.bind(UnboundSource.new)]
