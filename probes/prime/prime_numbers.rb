# targets: Integer#prime? Integer#prime_division Integer.each_prime Integer.from_prime_division Prime#each Prime#include? Prime#int_from_prime_division Prime#prime? Prime#prime_division Prime.each Prime.include? Prime.int_from_prime_division Prime.prime? Prime.prime_division
require "prime"
instance = Prime.instance
[-12, 0, 1, 2, 3, 9, 12, 17].each do |n|
  p [:membership, n, n.prime?, Prime.prime?(n), instance.prime?(n), Prime.include?(n), instance.include?(n)]
  begin
    factors = n.prime_division
    p [:factor, n, factors, instance.prime_division(n), Prime.prime_division(n)]
    p [:product, Integer.from_prime_division(factors), instance.int_from_prime_division(factors), Prime.int_from_prime_division(factors)]
  rescue ZeroDivisionError => e
    p [:factor, n, e.class]
  end
end
p [:enumerate, Integer.each_prime(11).to_a, Prime.each(11).to_a, instance.each(11).to_a, Prime.each(1).to_a]
