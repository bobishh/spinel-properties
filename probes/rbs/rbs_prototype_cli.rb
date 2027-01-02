# targets: RBS::CLI#run_prototype RBS::CLI#run_prototype_file RBS::CLI#run_annotate
require "rbs"
require "rbs/cli"
require "tmpdir"
require "stringio"
Dir.mktmpdir("prototype-") do |dir|
  Dir.chdir(dir) do
    File.write("demo.rb","class Demo; def size; 42; end; end")
    File.write("input.rbs","class Demo\n def size: () -> Integer\nend")
    out,err = StringIO.new,StringIO.new
    cli = RBS::CLI.new(stdout: out,stderr: err)
    opts = RBS::CLI::LibraryOptions.new
    opts.config_path = nil
    opts.core_root = nil
    cli.run_prototype(["rb","demo.rb"],opts)
    p [:prototype,out.string]
    out.reopen(+"")
    cli.run_prototype_file("rb",["demo.rb"])
    p [:file,out.string]
    out.reopen(+"")
    cli.run_annotate(["--no-system","--no-gems","--no-site","--no-home","input.rbs"],opts)
    p [:annotate,out.string,File.read("input.rbs")]
  end
end
