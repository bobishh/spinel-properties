# targets: Thread.stop
if Thread.list.length == 1
  begin
    Thread.stop
  rescue ThreadError => e
    p [:only_thread, e.class, Thread.current.alive?]
  end
end
