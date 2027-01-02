# targets: Process::Waiter#pid
# Thread.start constructs a waiter with no associated child process.
waiter = Process::Waiter.start { :finished }
p [waiter.class, waiter.value, waiter.pid]
