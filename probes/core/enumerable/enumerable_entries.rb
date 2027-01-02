# targets: Enumerable#entries Enumerable#to_a Enumerable#each_with_object
class EntryRows
  include Enumerable
  def each
    yield
    yield nil
    yield false
    yield [1, 2]
    yield 1, 2
    yield 1, nil, 3
  end
end
rows = EntryRows.new
p [:packed, rows.entries, rows.to_a]
memo = []
result = rows.each_with_object(memo) { |entry, acc| acc << entry }
p [:memo, result.equal?(memo), memo]
partial = []
stopped = rows.each_with_object(partial) { |entry, acc| break :stop if entry == false; acc << entry }
p [:early, stopped, partial]
