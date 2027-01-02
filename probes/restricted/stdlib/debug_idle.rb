# targets: DEBUGGER__.capture_frames DEBUGGER__.check_dir_authority DEBUGGER__.commands DEBUGGER__.create_unix_domain_socket_name DEBUGGER__.create_unix_domain_socket_name_prefix DEBUGGER__.debug DEBUGGER__.frame_depth DEBUGGER__.help DEBUGGER__.helps DEBUGGER__.info DEBUGGER__.log DEBUGGER__.parse_help DEBUGGER__.require_location DEBUGGER__.skip? DEBUGGER__.skip_all DEBUGGER__.step_in DEBUGGER__.unix_domain_socket_dir DEBUGGER__.unix_domain_socket_homedir DEBUGGER__.unix_domain_socket_tmpdir DEBUGGER__.warn Kernel#debugger Binding#b Binding#break
require "debug/session"
require "stringio"
require "tmpdir"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)
d = DEBUGGER__
p [debugger, binding.b, binding.break, d.step_in { :ok }]
p [d.frame_depth.positive?, d.capture_frames("fixture.invalid").any? { |f| f.path == __FILE__ },
   d.require_location.path == __FILE__]
p [d.parse_help.keys.first, d.helps.empty?, d.help.include?("step"), d.commands.key?("step")]
out = StringIO.new
d.instance_variable_set(:@logfile, out)
d.debug { "detail" }
d.info "notice"
d.warn "fixture"
p out.string.lines.map(&:chomp)
Dir.mktmpdir do |dir|
  ENV["HOME"] = ENV["TMPDIR"] = dir
  temp = d.unix_domain_socket_tmpdir
  home = d.unix_domain_socket_homedir
  p [d.check_dir_authority(temp) == temp, File.dirname(home) == dir,
     d.unix_domain_socket_dir == temp, d.create_unix_domain_socket_name.start_with?(d.create_unix_domain_socket_name_prefix)]
end
p [!!d.skip?, d.skip_all, d.skip?]
d.log(:WARN, "sample")
p out.string.include?("sample")
