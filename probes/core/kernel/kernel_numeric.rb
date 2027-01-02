# targets: Kernel.Integer Kernel.Float Kernel.Complex Kernel.Rational
p [:numbers, Kernel.Integer(" -0x10 "), Kernel.Integer("11", 2), Kernel.Float("1_0.5")]
p [:fractions, Kernel.Rational("-3/6"), Kernel.Complex("2-3i")]
p [:invalid, Kernel.Integer("3x", exception: false), Kernel.Float("bad", exception: false), Kernel.Rational("1/0", exception: false), Kernel.Complex("i!", exception: false)]
begin
  Kernel.Integer(nil)
rescue TypeError => e
  p [:nil, e.class]
end
