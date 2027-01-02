# targets: Enumerator#with_object
class Pairs
  include Enumerable
  def each
    return enum_for(:each) unless block_given?
    a = yield 1, 2
    b = yield 3, 4
    @answers = [a, b]
  end
  def answers
    @answers
  end
end

pairs = Pairs.new
memo = []
result = pairs.each.with_object(memo) do |entry, acc|
  acc << entry
  acc.length * 100
end
p [:pairs, result.equal?(memo), memo, pairs.answers]
e = pairs.each
p [:stored, e.with_object([]) { |entry, acc| acc << entry; false }, pairs.answers]
p [:boxed, [e, nil][0].with_object([]) { |entry, acc| acc << entry; nil }, pairs.answers]
