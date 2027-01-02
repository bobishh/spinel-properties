# targets: Fiber#storage Fiber#storage= Fiber.[] Fiber.[]=
Warning[:experimental] = false
f = Fiber.new do
  Fiber.current.storage = {item: 1}
  Fiber[:value] = false
  g = Fiber.new do
    old = Fiber[:item]
    Fiber[:item] = 2
    [old, Fiber[:value], Fiber[:item]]
  end
  before = Fiber.current.storage
  p [:child, g.resume, Fiber[:item]]
  Fiber[:value] = nil
  p [:copy, before, Fiber.current.storage]
  begin
    Fiber.current.storage = {"bad" => 1}
  rescue TypeError => e
    p [:invalid, e.class]
  end
end
f.resume
