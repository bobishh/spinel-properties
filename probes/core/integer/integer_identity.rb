# targets: Integer#denominator Integer#integer? Integer#magnitude Integer#next Integer#numerator Integer#ord Integer#size Integer#times Integer#to_i Integer#to_int Integer#zero?
[-9223372036854775808, -1, 0, 1, 9223372036854775807].each do |n|
  p [:representation, n, n.numerator, n.denominator, n.size, n.integer?, n.to_i, n.to_int]
  p [:derived, n.ord, n.zero?, n.next, n.magnitude]
end
[-1, 0, 3].each do |bound|
  values = []
  result = bound.times { |i| values << i }
  p [:iteration, bound, values, result]
end
