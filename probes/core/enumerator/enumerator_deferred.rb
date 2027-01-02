# targets: Enumerator#with_object

class YieldSequence
  def each
    yield
    yield nil
    yield false
    yield [1, 2]
    yield 1, 2
    yield 1, nil, 3
  end
end

source = YieldSequence.new.to_enum
p [:rest, source.with_object(:memo).map { |*args| args }]
