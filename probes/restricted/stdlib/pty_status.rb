# targets: PTY::ChildExited#status
require "pty"
event = PTY::ChildExited.new("fixture")
p [event.class, event.message, event.status]
