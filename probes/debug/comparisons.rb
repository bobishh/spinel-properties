# targets: DEBUGGER__.check_loglevel DEBUGGER__.compare_path DEBUGGER__::SkipPathHelper#skip_config_skip_path? DEBUGGER__::SkipPathHelper#skip_internal_path? DEBUGGER__::SkipPathHelper#skip_path?
require "debug/session"
raise "unexpected session" if defined?(DEBUGGER__::SESSION)

p [DEBUGGER__.check_loglevel(:WARN), DEBUGGER__.check_loglevel(:DEBUG)]
p [DEBUGGER__.compare_path("red.rb", "red.rb"), DEBUGGER__.compare_path("red.rb", "blue.rb")]
paths = Object.new.extend(DEBUGGER__::SkipPathHelper)
p [paths.skip_internal_path?("red.rb"), paths.skip_internal_path?("!eval:<internal:sample>")]
# Only nil bypasses the thread client unconditionally.
p [paths.skip_path?(nil), paths.skip_config_skip_path?("red.rb")]
raise "unexpected session" if defined?(DEBUGGER__::SESSION)
