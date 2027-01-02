# targets: TypeProf::Core::Service#add_workspace TypeProf::Core::Service#batch
require "typeprof"
require "tmpdir"
require "stringio"
Dir.mktmpdir("tp-") do |dir|
  Dir.chdir(dir) do
    Dir.mkdir("lib")
    Dir.mkdir("sig")
    File.write("lib/demo.rb","class Demo; def value; 1; end; end")
    service = TypeProf::Core::Service.new(display_indicator: false)
    service.add_workspace("lib","sig")
    p [:workspace,service.dump_declarations(File.expand_path("lib/demo.rb"))]
    output = StringIO.new
    service.batch(["lib/demo.rb"],output)
    p [:batch,output.string]
  end
end
