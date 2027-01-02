# targets: Tempfile#getpass Tempfile#getch Tempfile#cursor Tempfile#noecho Tempfile#cooked Tempfile#raw Tempfile#cooked! Tempfile#raw! Tempfile#echo? Tempfile#echo= Tempfile#console_mode Tempfile#iflush Tempfile#ioflush Tempfile#oflush Tempfile#ttyname Tempfile#winsize Tempfile#winsize=
require "io/console"
require "tempfile"
def closed_stream
  yield
  raise "closed stream accepted"
rescue IOError => e
  raise unless e.message.include?("closed stream")
  p [e.class, e.message]
end
file = Tempfile.new("closed", ".")
begin
  file.close
  raise unless file.closed?
  closed_stream { file.getpass } # outcome IOError
  closed_stream { file.getch } # outcome IOError
  closed_stream { file.cursor } # outcome IOError
  closed_stream { file.noecho { raise "unexpected block" } } # outcome IOError
  closed_stream { file.cooked { raise "unexpected block" } } # outcome IOError
  closed_stream { file.raw { raise "unexpected block" } } # outcome IOError
  closed_stream { file.cooked! } # outcome IOError
  closed_stream { file.raw! } # outcome IOError
  closed_stream { file.echo? } # outcome IOError
  closed_stream { file.echo = true } # outcome IOError
  closed_stream { file.console_mode } # outcome IOError
  closed_stream { file.iflush } # outcome IOError
  closed_stream { file.ioflush } # outcome IOError
  closed_stream { file.oflush } # outcome IOError
  closed_stream { file.ttyname } # outcome IOError
  closed_stream { file.winsize } # outcome IOError
  closed_stream { file.winsize = [24, 80] } # outcome IOError
ensure
  file.close!
end
