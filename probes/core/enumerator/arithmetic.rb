# targets: Enumerator::ArithmeticSequence#== Enumerator::ArithmeticSequence#=== Enumerator::ArithmeticSequence#begin Enumerator::ArithmeticSequence#each Enumerator::ArithmeticSequence#end Enumerator::ArithmeticSequence#eql? Enumerator::ArithmeticSequence#exclude_end? Enumerator::ArithmeticSequence#hash Enumerator::ArithmeticSequence#inspect Enumerator::ArithmeticSequence#last Enumerator::ArithmeticSequence#step
[(1..6).step(2), (6...1).step(-2), (5..1).step(2)].each do |seq|
  seen = []
  seq.each { |n| seen << n }
  p [:range, seq.begin, seq.end, seq.step, seq.exclude_end?, seq.inspect]
  p [:values, seen, seq.last, seq.last(2), seq.last(0)]
  other = (1..6).step(2)
  p [:relation, seq == other, seq === other, seq.eql?(other), seq.hash == other.hash]
end
