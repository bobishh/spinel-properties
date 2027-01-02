# targets: Kernel.format Kernel.sprintf
p [:named, Kernel.format("%{x} %<x>04d", x: 7)]
p [:signed, Kernel.sprintf("%+08.2f", -0.0), Kernel.format("%.2s", "λµz").encoding.name]
begin
  Kernel.sprintf("%")
rescue ArgumentError => e
  p [:invalid, e.class]
end
