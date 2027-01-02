# targets: Date#<=> Date#=== Date#eql? Date#hash
require "date"
day = Date.new(2024, 2, 29)
[day - 1, day + 1, Date.jd(day.jd), day.julian, DateTime.new(2024, 2, 29, 12)].each do |other|
  p [:compare, other.to_s, day <=> other, day === other, day.eql?(other)]
  p [:hash, day.hash == other.hash] if day.eql?(other)
end
p [:unrelated, day <=> nil, day === "2024-02-29", day.eql?(day.jd)]
