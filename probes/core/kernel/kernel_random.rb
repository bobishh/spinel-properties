# targets: Kernel.rand Kernel.srand
Kernel.srand(177)
first = [Kernel.rand(7), Kernel.rand(0), Kernel.rand(-3), Kernel.rand(3..5)]
p [:seed, Kernel.srand(177)]
again = [Kernel.rand(7), Kernel.rand(0), Kernel.rand(-3), Kernel.rand(3..5)]
p [:repeat, first == again, (0...7).cover?(first[0]), (0.0...1.0).cover?(first[1]), (0...3).cover?(first[2]), (3..5).cover?(first[3])]
begin
  Kernel.rand(nil)
rescue TypeError => e
  p [:invalid, e.class]
end
