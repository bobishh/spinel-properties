# targets: DEBUGGER__::Config#[] DEBUGGER__::Config#[]= DEBUGGER__::Config#append_config DEBUGGER__::Config#inspect DEBUGGER__::Config#set_config DEBUGGER__::Config#update DEBUGGER__::Config.config DEBUGGER__::Config.config_to_env_hash DEBUGGER__::Config.parse_argv DEBUGGER__::Config.parse_config_value
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "pp"
ENV.delete_if { |name, _| name.start_with?("RUBY_DEBUG_") }
ENV["NO_COLOR"] = "1"
require "debug/config"
raise "unexpected session" if defined?(DEBUGGER__::SESSION)
c = DEBUGGER__::CONFIG
k = DEBUGGER__::Config
p [k.config.frozen?, k.parse_argv([])[:no_color], c.inspect.include?("show_frames")]
p [k.parse_config_value(:no_color, "1"), k.parse_config_value(:show_frames, "12"), k.parse_config_value(:log_level, "INFO")]
c[:show_frames] = "3"
p c[:show_frames]
c.set_config(show_src_lines: "4")
c.append_config(:skip_path, "local:extra")
p [c[:show_src_lines], c[:skip_path]]
c.update(k.config.merge(show_frames: 8))
p [c[:show_frames], k.config_to_env_hash({ show_frames: 8, no_color: true }).values.sort]
begin
  c.set_config(missing_entry: 2)
rescue RuntimeError => e
  p e.message
end
