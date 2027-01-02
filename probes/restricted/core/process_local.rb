# targets: Process.setproctitle Process.warmup
original = $0
title = "ruby probe worker"
p [:title, Process.setproctitle(title) == title, $0 == original]
begin
  Process.setproctitle("a\0b")
rescue ArgumentError => e
  p [:invalid_title, e.class, $0 == original]
end
p [:warmup, Process.warmup, $0 == original]
