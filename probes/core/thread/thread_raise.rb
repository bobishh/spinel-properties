# targets: Thread#raise
worker = Thread.new do
  begin
    Thread.current.raise(ArgumentError, "local")
  rescue ArgumentError => e
    [e.class, e.message]
  end
end
p [:caught, worker.value]
p [:finished, worker.raise(RuntimeError), worker.value]
