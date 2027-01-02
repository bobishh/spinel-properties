# targets: RBS::CLI::LibraryOptions#core_root= RBS::CLI::LibraryOptions#config_path= RBS::CLI::LibraryOptions#dirs RBS::Diff#each_diff RBS::CLI#run_diff RBS::CLI#run_subtract RBS::Subtractor#call
require "rbs"
require "rbs/cli"
require "tmpdir"
require "stringio"
Dir.mktmpdir("diff-") do |dir|
  Dir.chdir(dir) do
    options = RBS::CLI::LibraryOptions.new
    options.core_root = nil
    options.config_path = nil
    common = "class BasicObject\n def initialize: () -> void\nend\nclass Object < BasicObject\nend\nclass Module < Object\nend\nclass Class < Module\n def new: (*untyped) -> instance\nend\n"
    File.write("core.rbs",common)
    options.dirs << "core.rbs"
    Dir.mkdir("old")
    Dir.mkdir("new")
    File.write("old/demo.rbs","class Demo\n def value: () -> bool\nend\n")
    File.write("new/demo.rbs","class Demo\n def value: () -> nil\n def id: () -> bool\nend\n")
    diff = RBS::Diff.new(type_name: RBS::TypeName.parse("::Demo"),library_options: options,before_path: ["old"],after_path: ["new"])
    diff.each_diff { |a,b| p [:change,a,b] }
    out = StringIO.new
    cli = RBS::CLI.new(stdout: out,stderr: StringIO.new)
    cli.run_diff(%w[--format markdown --type-name Demo --before old --after new],options)
    p [:markdown,out.string]
    out.reopen(+"")
    cli.run_subtract(["new/demo.rbs","old/demo.rbs"],options)
    p [:subtract,out.string]
    env = RBS::Environment.new
    buf,dirs,decls = RBS::Parser.parse_signature(File.read("old/demo.rbs"))
    env.add_signature(buffer: buf,directives: dirs,decls: decls)
    decls = RBS::Parser.parse_signature(File.read("new/demo.rbs")).last
    sub = RBS::Subtractor.new(decls,env).call
    p [:remaining,sub.first.members.map(&:name)]
  end
end
