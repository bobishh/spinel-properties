# targets: Thread.abort_on_exception= Thread.report_on_exception= Thread.ignore_deadlock Thread.ignore_deadlock= Fiber.set_scheduler Fiber#kill
report=Thread.report_on_exception
fail_fast=Thread.abort_on_exception
guard=Thread.ignore_deadlock
begin
  Thread.report_on_exception=!report
  Thread.abort_on_exception=!fail_fast
  Thread.ignore_deadlock=guard
  p [Thread.report_on_exception==report,Thread.abort_on_exception==fail_fast,Thread.ignore_deadlock==guard]
ensure
  Thread.report_on_exception=report
  Thread.abort_on_exception=fail_fast
end
p [Fiber.set_scheduler(nil),Fiber.scheduler]
events=[]
f=Fiber.new do
  begin
    Fiber.yield :started
  ensure
    events << :cleanup
  end
end
p f.resume
f.kill
p [events,f.alive?]
