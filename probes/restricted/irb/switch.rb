# targets: IRB::JobManager#kill IRB::JobManager#switch
require "irb"
IRB.conf[:MAIN_CONTEXT]=Struct.new(:irb).new(Object.new)
require "irb/ext/multi-irb"
jobs=IRB.JobManager
begin
  jobs.switch(0)
rescue StandardError => e
  p e.class
end
begin
  jobs.kill(999)
rescue StandardError => e
  p e.class
end
