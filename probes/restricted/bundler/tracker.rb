# targets: Bundler::ConnectionPool::ForkTracker#_fork
require "bundler"
require "bundler/vendor/connection_pool/lib/connection_pool"
class LocalTracker
  def initialize(value)
    @value=value
  end
  def _fork
    @value
  end
  prepend Bundler::ConnectionPool::ForkTracker
end
p [LocalTracker.new(42)._fork,LocalTracker.new(0)._fork]
