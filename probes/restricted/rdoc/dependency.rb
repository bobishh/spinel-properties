# targets: RDoc::RI::Driver#start_server
require "rdoc"
require "rdoc/rdoc"
require "rdoc/ri/driver"
class OfflineDriver < RDoc::RI::Driver
  def require(name)
    raise LoadError, name if name=="webrick"
    super
  end
end
abort if defined?(WEBrick)
begin
  OfflineDriver.allocate.start_server
rescue SystemExit => e
  p e.status
end
