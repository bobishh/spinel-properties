# targets: Method#== Method#dup Method#clone Method#eql? Method#hash
class BoundSample
  def read
    42
  end
  alias fetch read
end
r = BoundSample.new
m = r.method(:read)
m.freeze
[m, m.dup, m.clone, r.method(:fetch), BoundSample.new.method(:read)].each do |other|
  p [:identity, m.equal?(other), m == other, m.eql?(other), other.frozen?, other.receiver.equal?(r), other.call]
  p [:hash, m.hash == other.hash] if m.eql?(other)
end
p [:absent, m == nil]
