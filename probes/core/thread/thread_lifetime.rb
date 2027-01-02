# targets: Thread.current Thread.main Thread.list Thread.new Thread.start Thread.fork Thread.pass Thread#alive? Thread#join Thread#group Thread#status Thread#stop? Thread#value Thread#wakeup Thread#run
main = Thread.current
p [:main, main == Thread.main, Thread.list.include?(main), main.alive?, main.stop?]
a = Thread.new(2) { |n| [n * 2, Thread.current == main] }
b = Thread.start(3) { |n| n + 1 }
c = Thread.fork { :forked }
Thread.pass
[a, b, c].each do |t|
  p [:done, t.join.equal?(t), t.value, t.status, t.alive?, t.stop?, t.group == main.group, Thread.list.include?(t)]
end
begin
  a.wakeup
rescue ThreadError => e
  p [:dead_wakeup, e.class]
end
begin
  b.run
rescue ThreadError => e
  p [:dead_run, e.class]
end
