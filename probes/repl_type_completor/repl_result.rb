# targets: ReplTypeCompletor::Result#completion_candidates ReplTypeCompletor::Result#doc_namespace ReplTypeCompletor::RequirePaths.require_relative_completions ReplTypeCompletor::RequirePaths.require_completions
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "repl_type_completor"
m = ReplTypeCompletor
obj = m.analyze("[].len", binding: binding)
p [obj.completion_candidates.include?("gth"), obj.doc_namespace("gth")]
Dir.mkdir("local")
File.write("local/demo.rb","")
p m::RequirePaths.require_relative_completions("local/de", "main.rb")
paths = m::RequirePaths
def paths.gem_and_system_load_paths
  ["."]
end
p paths.require_completions("local/de")
