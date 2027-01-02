# targets: Integer#% Integer#* Integer#- Integer#-@ Integer#> Integer#>= Integer#ceildiv
[-9, 0, 9, 9223372036854775807].each do |x|
  [-4, 0, 4].each do |y|
    p [:ops, x, y, -x, x - y, x * y, x > y, x >= y]
    begin
      p [:remainder, x % y]
    rescue ZeroDivisionError => e
      p [:remainder, e.class]
    end
    begin
      p [:ceiling, x.ceildiv(y)]
    rescue ZeroDivisionError => e
      p [:ceiling, e.class]
    end
  end
end
