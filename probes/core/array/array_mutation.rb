# targets: Array#push Array#append Array#prepend Array#unshift Array#slice! Array#rotate!
xs = [2]
p [:ends, xs.push(3, 4).equal?(xs), xs.unshift(0, 1).equal?(xs), xs]
p [:aliases, xs.append(5, 6).equal?(xs), xs.prepend(-2, -1).equal?(xs), xs]
p [:rotate, xs.rotate!(-10).equal?(xs), xs]
p [:slice, xs.slice!(-3, 9), xs]
p [:range, xs.slice!(1...3), xs]
p [:outside, xs.slice!(9), xs.slice!(0, -1), xs.slice!(xs.length, 3), xs]
xs.freeze
begin
  p [:frozen, xs.slice!(99)]
rescue FrozenError => e
  p [:frozen, e.class, xs]
end
