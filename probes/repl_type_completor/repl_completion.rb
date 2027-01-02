# targets: ReplTypeCompletor.analyze ReplTypeCompletor.handle_exception ReplTypeCompletor.info ReplTypeCompletor.last_completion_error ReplTypeCompletor.rbs_load_error ReplTypeCompletor.rbs_load_started? ReplTypeCompletor.rbs_loaded?
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "repl_type_completor"
m = ReplTypeCompletor
p [m.info.include?("ReplTypeCompletor"), m.rbs_loaded?, m.rbs_load_started?, m.rbs_load_error]
p m.analyze(" ", binding: binding).nil?
p m.analyze("[].len", binding: binding).class
m.handle_exception(ArgumentError.new("bad"))
p [m.last_completion_error.class, m.last_completion_error.message]
