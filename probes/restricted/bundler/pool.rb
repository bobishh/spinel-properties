# targets: Bundler::Digest.sha1 Bundler::ConnectionPool#size Bundler::ConnectionPool#auto_reload_after_fork Bundler::ConnectionPool#available Bundler::ConnectionPool::TimedStack#length Bundler::ConnectionPool#idle Bundler::ConnectionPool::TimedStack#idle Bundler::ConnectionPool#checkout Bundler::ConnectionPool::TimedStack#pop Bundler::ConnectionPool#checkin Bundler::ConnectionPool::TimedStack#push Bundler::ConnectionPool#with Bundler::ConnectionPool#discard_current_connection Bundler::ConnectionPool::TimedStack#decrement_created Bundler::ConnectionPool#then Bundler::ConnectionPool#reload Bundler::ConnectionPool::TimedStack#shutdown Bundler::ConnectionPool#reap Bundler::ConnectionPool::TimedStack#reap Bundler::ConnectionPool.after_fork Bundler::ConnectionPool#shutdown Bundler::ConnectionPool::TimedStack#empty? Bundler::ConnectionPool::TimedStack#max Bundler::ConnectionPool::TimedStack#<< Bundler::ConnectionPool.wrap Bundler::ConnectionPool::Wrapper#wrapped_pool Bundler::ConnectionPool::Wrapper#respond_to? Bundler::ConnectionPool::Wrapper#with Bundler::ConnectionPool::Wrapper#pool_size Bundler::ConnectionPool::Wrapper#pool_available Bundler::ConnectionPool::Wrapper#method_missing Bundler::ConnectionPool::Wrapper#pool_shutdown Bundler::CIDetector.ci? Bundler::CIDetector.ci_strings
require "rubygems"
require "bundler"
require "bundler/vendor/connection_pool/lib/connection_pool"
require "bundler/ci_detector"
require "bundler/digest"
klass = Bundler::ConnectionPool
pool = klass.new(size: 2) { [] }
p [pool.size,pool.auto_reload_after_fork,pool.available,pool.idle]
pool.checkout << "widget"
pool.checkin
pool.with { |items| p items; pool.discard_current_connection { |old| old.clear } }
p pool.then { |items| items.length }
pool.reload { |items| items.clear }
pool.with { |items| items << "demo" }
pool.reap(0) { |items| items.clear }
klass.after_fork
pool.shutdown { |items| items.clear }
stack = klass::TimedStack.new(1) { "unit" }
unit = stack.pop
p [unit,stack.empty?,stack.length,stack.idle,stack.max]
stack << unit
stack.shutdown { |item| p item }
wrapper = klass.wrap(size: 1) { ["a","b"] }
p [wrapper.wrapped_pool.size,wrapper.respond_to?(:join),wrapper.pool_size,wrapper.pool_available,wrapper.join("-")]
wrapper.with { |items| p items.size }
wrapper.pool_shutdown { |items| items.clear }
p [Bundler::CIDetector.ci?,Bundler::CIDetector.ci_strings]
p Bundler::Digest.sha1("offline").size
