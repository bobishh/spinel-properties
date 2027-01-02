# targets: Thread#backtrace Thread#backtrace_locations Thread.each_caller_location Thread::Backtrace.limit Thread::Backtrace::Location#absolute_path Thread::Backtrace::Location#base_label Thread::Backtrace::Location#inspect Thread::Backtrace::Location#label Thread::Backtrace::Location#lineno Thread::Backtrace::Location#path Thread::Backtrace::Location#to_s
def location_probe
  t = Thread.current
  loc = t.backtrace_locations.find { |l| l.base_label == "location_probe" }
  p [:path, loc.path == __FILE__, loc.absolute_path == File.expand_path(__FILE__), loc.lineno > 0]
  p [:label, loc.base_label, loc.label.include?("location_probe"), loc.inspect.include?("location_probe"), loc.to_s.include?("location_probe")]
  names = []
  Thread.each_caller_location { |l| names << l.base_label if l.base_label == "location_wrapper" }
  p [:frames, names, t.backtrace.any? { |line| line.include?("location_probe") }, Thread::Backtrace.limit]
end
def location_wrapper
  location_probe
end
location_wrapper
t = Thread.new { 1 }.join
p [:dead, t.backtrace, t.backtrace_locations]
