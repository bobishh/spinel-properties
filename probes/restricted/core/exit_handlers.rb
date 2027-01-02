# targets: Kernel.trap Signal.trap
# EXIT is a Ruby worker callback. Restore the previous handler before exit.
events = []
first = proc { events << :first }
second = proc { events << :second }
old = Signal.trap("EXIT", first)
previous = Kernel.trap(:EXIT, second)
restored = Signal.trap("EXIT", old)
p [:replaced, previous.equal?(first), restored.equal?(second), events]
begin
  Kernel.trap("NO_SUCH_SIGNAL", first)
rescue ArgumentError => e
  p [:unknown, e.class, events]
end
