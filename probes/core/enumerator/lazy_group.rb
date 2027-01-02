# targets: Enumerator::Lazy#chunk Enumerator::Lazy#chunk_while Enumerator::Lazy#slice_after Enumerator::Lazy#slice_before Enumerator::Lazy#slice_when
[[], [0], [1, 1, 2, 4, 4, 1]].each do |xs|
  stream = xs.lazy
  p [:chunk, stream.chunk { |x| x.odd? }.force, stream.chunk_while { |a, b| b == a }.force]
  p [:slice, stream.slice_after(&:even?).force, stream.slice_before(&:even?).force, stream.slice_when { |a, b| a > b }.force]
end
