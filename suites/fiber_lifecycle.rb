def trace(family, op, a, b, k)
  fiber = Fiber.new do
    Fiber.yield(a) unless op == "return"
    raise ArgumentError if op == "raise"
    b
  end
  log = [fiber.alive?]
  begin
    log << fiber.resume << fiber.alive?
    log << fiber.resume(b) << fiber.alive? unless op == "return"
  rescue StandardError => error
    log << error.class.name << fiber.alive?
  end
  begin
    log << fiber.resume(k)
  rescue StandardError => error
    log << error.class.name
  end
  [log, fiber.alive?]
end
