# targets: Fiber#backtrace Fiber#backtrace_locations Fiber#inspect Fiber#to_s Fiber#transfer
f = Fiber.new do |origin|
  value = origin.transfer(:paused)
  [:done, value]
end
p [:before, f.inspect.include?("created"), f.to_s.include?("Fiber")]
p [:start, f.transfer(Fiber.current)]
p [:paused, f.backtrace.empty?, f.backtrace_locations.first.path == __FILE__]
p [:finish, f.transfer(42), f.backtrace, f.backtrace_locations]
begin
  f.transfer(:extra)
rescue FiberError => e
  p [:dead, e.class]
end
