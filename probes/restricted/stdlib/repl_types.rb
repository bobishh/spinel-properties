# targets: ReplTypeCompletor.load_rbs ReplTypeCompletor.preload_rbs ReplTypeCompletor::Types.load_rbs_builder ReplTypeCompletor::Types.preload_rbs_builder
require "repl_type_completor"
require "tmpdir"
Dir.mktmpdir do |root|
  Dir.chdir(root) do
    Dir.mkdir("sig")
    File.write("sig/demo.rbs", "class Demo\nend\n")
    p ReplTypeCompletor::Types.load_rbs_builder.class
    worker = ReplTypeCompletor.preload_rbs
    worker&.join
    p ReplTypeCompletor::Types.preload_rbs_builder
    p [ReplTypeCompletor.rbs_loaded?, ReplTypeCompletor.load_rbs.class, ReplTypeCompletor.preload_rbs]
  end
end
