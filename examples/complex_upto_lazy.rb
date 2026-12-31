z = [Complex(1, 0), 2][ARGV.size]
begin
  e = 1.upto(z)
  p :created
  p e.next
rescue => error
  p error.class
end
