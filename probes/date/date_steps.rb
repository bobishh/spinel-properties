# targets: Date#downto Date#next Date#step Date#succ Date#upto
require "date"
[Date.new(1582, 10, 4), Date.new(2024, 2, 28)].each do |d|
  last = d + 3
  p [:next, d.to_s, d.next.to_s, d.succ.to_s]
  ascending = []
  descending = []
  skipped = []
  d.upto(last) { |day| ascending << day.to_s }
  last.downto(d) { |day| descending << day.to_s }
  last.step(d, -2) { |day| skipped << day.to_s }
  p [:series, ascending, descending, skipped, last.upto(d).to_a]
end
