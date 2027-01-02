# targets: Float#< Float#<= Float#== Float#=== Float#angle Float#arg Float#eql? Float#hash Float#inspect Float#magnitude Float#phase Float#to_f Float#to_int
[-3.75, -0.0, 0.0, 1.0, Float::INFINITY, Float::NAN].each do |x|
  p [:order, x.inspect, x < 0, x <= 0, x == x, x === x, x.eql?(x)]
  p [:angles, x.angle, x.arg, x.phase, x.magnitude]
  begin
    p [:conversion, x.to_f, x.to_int]
  rescue FloatDomainError => e
    p [:conversion, e.class]
  end
end
p [:zero, -0.0.eql?(0.0), -0.0.hash == 0.0.hash]
