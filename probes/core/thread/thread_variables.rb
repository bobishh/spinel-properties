# targets: Thread#[] Thread#[]= Thread#fetch Thread#key? Thread#keys Thread#thread_variable? Thread#thread_variable_get Thread#thread_variable_set Thread#thread_variables
t = Thread.new do
  x = Thread.current
  x[:probe] = false
  x.thread_variable_set(:probe, 7)
  before = [x.key?(:probe), x.fetch(:probe), x.keys.include?(:probe), x.thread_variable?(:probe), x.thread_variables.include?(:probe)]
  other = Fiber.new { [x[:probe], x.thread_variable_get(:probe), x.fetch(:probe, :default)] }.resume
  x[:probe] = nil
  [before, other, x.key?(:probe), x.thread_variable_get(:probe), x.fetch(:probe) { :missing }]
end
p [:state, t.value, Thread.current.key?(:probe)]
