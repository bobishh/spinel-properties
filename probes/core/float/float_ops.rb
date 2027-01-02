# targets: Float#% Float#+ Float#- Float#fdiv Float#modulo Float#quo
[-3.5, -0.0, 0.0, 3.5].each do |x|
  [-2.0, 0.0, 2.0].each do |y|
    p [:arithmetic, x, y, x + y, x - y, x.fdiv(y), x.quo(y)]
    begin
      p [:remainder, x % y]
    rescue ZeroDivisionError => e
      p [:remainder, e.class]
    end
    begin
      p [:modulo, x.modulo(y)]
    rescue ZeroDivisionError => e
      p [:modulo, e.class]
    end
  end
end
