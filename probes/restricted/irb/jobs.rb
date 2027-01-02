# targets: IRB.JobManager IRB::JobManager#current_job IRB::JobManager#current_job= IRB::JobManager#delete IRB::JobManager#insert IRB::JobManager#inspect IRB::JobManager#irb IRB::JobManager#main_irb IRB::JobManager#main_thread IRB::JobManager#n_jobs IRB::JobManager#search IRB::JobManager#thread
require "irb"
ctx=Struct.new(:irb_name,:main).new("example","main")
session=Struct.new(:context).new(ctx)
IRB.conf[:MAIN_CONTEXT]=Struct.new(:irb).new(session)
require "irb/ext/multi-irb"
manager=IRB.JobManager
manager.insert(session)
manager.current_job=session
p [manager.current_job==session,manager.n_jobs,manager.thread(0)==Thread.current,manager.irb(0)==session]
p [manager.main_thread==Thread.current,manager.main_irb==session,manager.search(0).last==session,manager.inspect.include?("example")]
manager.delete(1)
p manager.n_jobs
