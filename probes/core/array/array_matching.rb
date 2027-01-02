# targets: Array#count Array#detect Array#find Array#find_index Array#include? Array#index Array#rfind
[[], [4, 3, 2, 3, 6], [1, 3]].each do |xs|
  p [:match, xs.count, xs.count(3), xs.count { |x| x.even? }, xs.include?(3), xs.index(3), xs.find_index { |x| x > 3 }]
  visited = []
  last = xs.rfind { |x| visited << x; x.odd? }
  p [:first_last, xs.find { |x| x.odd? }, xs.detect { |x| x.even? }, last, visited]
end
xs = [nil, false, 0, 1]
p [:falsey, xs.find(false) { |x| x == false }, xs.include?(nil), xs.index(false), xs.find_index(nil)]
