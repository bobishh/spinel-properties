# targets: Tempfile#wait_readable Tempfile#wait_writable Tempfile#wait_priority Tempfile#wait
require "io/wait"
require "tempfile"
file = Tempfile.new("ready", ".")
begin
  file.write("x")
  file.rewind
  p [!!file.wait_readable(0), !!file.wait_writable(0), !!file.wait_priority(0), !!file.wait(0)]
  p file.read
  p [!!file.wait_readable(0), file.eof?]
ensure
  file.close!
end
