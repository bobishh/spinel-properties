# targets: IRB.init_config IRB.init_error IRB.parse_opts IRB.setup IRB.run_config IRB.load_modules IRB.version IRB.conf IRB.initialized? IRB.raise_validation_error IRB.validate_config IRB.rc_file IRB.irbrc_files IRB.set_measure_callback IRB.unset_measure_callback IRB.irb_exit
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
ENV["IRBRC"] = File.expand_path("local.irbrc")
ENV["XDG_CONFIG_HOME"] = Dir.pwd
ENV["IRB_LANG"] = "en_US.UTF-8"
IRB.setup(nil, argv: %w[-f --nocolorize --noautocomplete --nomultiline --nosingleline --noprompt])
IRB.conf[:USE_PAGER] = false
p [IRB.initialized?, IRB.version == IRB.conf[:VERSION], IRB.conf[:RC], IRB.conf[:PROMPT_MODE]]
p [File.basename(IRB.rc_file("rc")), IRB.irbrc_files]
IRB.init_config(nil)
IRB.init_error
IRB.parse_opts(argv: %w[-f --noecho])
IRB.run_config
IRB.load_modules
p [IRB.conf[:RC], IRB.conf[:ECHO]]
p IRB.set_measure_callback { :done }.first
p IRB.conf[:MEASURE_CALLBACKS].size
IRB.unset_measure_callback
p IRB.conf[:MEASURE_CALLBACKS].size
IRB.conf[:BACK_TRACE_LIMIT] = false
begin
  IRB.validate_config
rescue TypeError => e
  p [e.class, e.message]
end
begin
  IRB.raise_validation_error("bad")
rescue TypeError => e
  p [e.class, e.message]
end
p catch(:IRB_EXIT) { IRB.irb_exit }
