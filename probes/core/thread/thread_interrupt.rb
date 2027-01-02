# targets: Thread.handle_interrupt Thread.pending_interrupt? Thread#pending_interrupt?
p [:before, Thread.pending_interrupt?, Thread.current.pending_interrupt?]
p [:inside, Thread.handle_interrupt(RuntimeError => :never) { Thread.current.pending_interrupt?(RuntimeError) }]
begin
  Thread.handle_interrupt(RuntimeError => :bad) { :unexpected }
rescue ArgumentError => e
  p [:invalid, e.class]
end
