# targets: Prime.method_added
require "prime"
class Prime
  def first_primes(bound)
    each(bound).to_a
  end
end
p [:delegated, Prime.first_primes(5), Prime.instance.first_primes(1)]
