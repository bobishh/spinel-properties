# targets: IRB::BaseCompletor#command_candidates IRB::BaseCompletor#completion_candidates IRB::BaseCompletor#doc_namespace IRB::BaseCompletor#retrieve_files_to_require_from_load_path IRB::BaseCompletor#retrieve_files_to_require_relative_from_current_dir IRB::BaseCompletor#retrieve_gem_and_system_load_path IRB::InputCompletor.retrieve_completion_data IRB::RegexpCompletor#complete_require_path IRB::RegexpCompletor#completion_candidates IRB::RegexpCompletor#doc_namespace IRB::RegexpCompletor#inspect IRB::RegexpCompletor#retrieve_completion_data IRB::RegexpCompletor#select_message IRB::TypeCompletor#completion_candidates IRB::TypeCompletor#doc_namespace IRB::TypeCompletor#inspect
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
ENV["IRBRC"] = File.expand_path("local.irbrc")
ENV["XDG_CONFIG_HOME"] = Dir.pwd
ENV["IRB_LANG"] = "en_US.UTF-8"
IRB.setup(nil, argv: %w[-f --nocolorize --noautocomplete --nomultiline --nosingleline --noprompt])
IRB.conf[:USE_PAGER] = false
File.write("case.txt", "1 + 2\n")
io = IRB::FileInputMethod.new("case.txt")
ws = IRB::WorkSpace.new(binding)
session = IRB::Irb.new(ws, io)
c = session.context
IRB.conf[:MAIN_CONTEXT] = c
require "repl_type_completor"
class LocalCompletion < IRB::BaseCompletor
  def retrieve_gem_and_system_load_path
    ["."]
  end
end
File.write("local_demo.rb", "")
base = IRB::BaseCompletor.new
p [base.command_candidates("hel").include?("help"), base.retrieve_gem_and_system_load_path.all?(String)]
p [LocalCompletion.new.retrieve_files_to_require_from_load_path, base.retrieve_files_to_require_relative_from_current_dir]
[:completion_candidates, :doc_namespace].each do |name|
  begin
    base.public_send(name, "", "hel", "", bind: binding)
  rescue NotImplementedError => e
    p [name, e.class]
  end
end
r = IRB::RegexpCompletor.new
p [r.inspect, r.select_message("a", "pr", %w[foo print prop])]
p r.complete_require_path('"local_', "require_relative ", "")
p r.retrieve_completion_data("[].len", bind: binding, doc_namespace: false).include?("[].length")
p IRB::InputCompletor.retrieve_completion_data("[].len", bind: binding).include?("[].length")
[r, IRB::TypeCompletor.new(c)].each do |comp|
  p [comp.class, comp.inspect.empty?, comp.completion_candidates("", "[].len", "", bind: binding).include?("[].length")]
  p comp.doc_namespace("", "[].length", "", bind: binding)
end
