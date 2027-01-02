# targets: Fiber.blocking Fiber.blocking? Fiber.current_scheduler Fiber.schedule Fiber.scheduler
p [:scheduler, Fiber.scheduler, Fiber.current_scheduler]
f = Fiber.new(blocking: false) do
  p [:before, Fiber.blocking?]
  p [:during, Fiber.blocking { Fiber.blocking? }, Fiber.blocking?]
end
f.resume
begin
  Fiber.schedule { :never }
rescue RuntimeError => e
  p [:missing, e.class]
end
