# targets: Tempfile#close_read Tempfile#close_write
require "tempfile"
file = Tempfile.new("duplex", ".")
begin
  begin
    file.close_read # outcome IOError
  rescue IOError => e
    raise unless e.message.include?("non-duplex")
    p e.message
  end
  begin
    file.close_write # outcome IOError
  rescue IOError => e
    raise unless e.message.include?("non-duplex")
    p e.message
  end
  p file.closed?
ensure
  file.close!
end
