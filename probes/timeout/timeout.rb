# targets: Timeout::Error.handle_timeout
require "timeout"
p Timeout::Error.handle_timeout("limit") { |e| [e.class,e.message] }
begin
 Timeout::Error.handle_timeout("limit") { |e| raise e }
rescue Timeout::Error => e
 p [e.class,e.message]
end
