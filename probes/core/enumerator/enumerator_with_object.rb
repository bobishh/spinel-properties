# targets: Enumerator#with_object
# #22057. The block receives one packed entry and the original memo.
class YieldRows
  def rows
    yield 1, 2
    yield 3, 4
  end
end

memo = []
result = YieldRows.new.to_enum(:rows).with_object(memo) do |entry, acc|
  acc << entry
end
p [:pairs, result.equal?(memo), memo]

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
p [:mixed, source.with_object([]) { |entry, acc| acc << entry }]
p [:destructure, YieldRows.new.enum_for(:rows).with_object([]) { |(a, b), acc| acc << [b, a] }]
