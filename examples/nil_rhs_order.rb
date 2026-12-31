def test(k)
  n = k == 0 ? nil : 1
  n < (1 / k)
rescue => error
  error.class
end
p test(ARGV.size), test(ARGV.size + 1)
