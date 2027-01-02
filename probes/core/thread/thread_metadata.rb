# targets: Thread#name Thread#name= Thread#priority Thread#priority= Thread#native_thread_id Thread#abort_on_exception Thread#abort_on_exception= Thread#report_on_exception Thread#report_on_exception= Thread#inspect Thread#to_s Thread.abort_on_exception Thread.report_on_exception
p [:defaults, Thread.abort_on_exception, Thread.report_on_exception]
worker = Thread.new do
  t = Thread.current
  t.name = "probe"
  t.priority = 0
  t.abort_on_exception = false
  t.report_on_exception = false
  [t.name, t.priority, t.native_thread_id.is_a?(Integer), t.abort_on_exception, t.report_on_exception, t.inspect.include?("probe"), t.to_s.include?("probe")]
end
p [:inside, worker.value]
p [:finished, worker.name, worker.native_thread_id, worker.inspect.include?("dead")]
