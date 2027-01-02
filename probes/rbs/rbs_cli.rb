# targets: RBS::CLI::LibraryOptions#setup_library_options RBS::CLI#parse_logging_options RBS::CLI::LibraryOptions#core_root RBS::CLI::LibraryOptions#libs RBS::CLI::LibraryOptions#repos RBS::CLI::LibraryOptions#config_path RBS::CLI::LibraryOptions#loader RBS::CLI#test_opt RBS::CLI#has_parser? RBS::CLI#stderr RBS::CLI#stdout RBS::CLI#run RBS::CLI#original_args RBS::CLI#run_ast RBS::CLI#run_list RBS::CLI#run_ancestors RBS::CLI#run_methods RBS::CLI#run_method RBS::CLI#run_constant RBS::CLI#run_paths RBS::CLI#run_parse RBS::CLI#run_validate RBS::CLI#run_collection RBS::CLI#collection_options RBS::CLI#run_test RBS::CLI#run_vendor RBS::CLI::ColoredIO#puts RBS::CLI::ColoredIO#puts_red RBS::CLI::ColoredIO#puts_green RBS::CLI::ColoredIO#stdout
require "rbs"
require "rbs/cli"
require "tmpdir"
require "stringio"
require "json"
require "optparse"
Dir.mktmpdir("cli-") do |dir|
  Dir.chdir(dir) do
    Dir.mkdir("sig")
    File.write("sig/example.rbs","class BasicObject\n def initialize: () -> void\nend\nclass Object < BasicObject\nend\nclass Module < Object\nend\nclass Class < Module\n def new: (*untyped) -> instance\nend\nclass Demo < Object\n def test: () -> bool\nend\nFLAG: bool\n")
    opts = RBS::CLI::LibraryOptions.new
    parser = OptionParser.new
    opts.setup_library_options(parser)
    out,err = StringIO.new,StringIO.new
    cli = RBS::CLI.new(stdout: out,stderr: err)
    cli.parse_logging_options(parser)
    parser.parse!(%w[--no-stdlib --no-collection -I sig --log-level error])
    p [:options,opts.core_root,opts.libs,opts.repos,opts.dirs,opts.config_path,opts.loader.dirs.map(&:to_s)]
    opts.core_root = nil
    opts.config_path = Pathname("sample.yaml")
    p [:test_options,cli.test_opt(opts),cli.has_parser?,cli.stderr.equal?(err),cli.stdout.equal?(out)]
    cli.run(["version"])
    p [:version,cli.original_args,out.string.include?(RBS::VERSION)]
    out.reopen(+"")
    cli.run_ast([],opts)
    p [:ast,JSON.parse(out.string).size]
    out.reopen(+"")
    cli.run_list([],opts)
    cli.run_ancestors(["Demo"],opts)
    cli.run_methods(["Demo"],opts)
    cli.run_method(["Demo","test"],opts)
    cli.run_constant(["FLAG"],opts)
    cli.run_paths([],opts)
    p [:queries,out.string.lines.map(&:chomp)]
    out.reopen(+"")
    cli.run_parse(["--type","-e","String?"],opts)
    cli.run_validate([],opts)
    p [:validate,out.string.lines.size,err.string.lines.size]
    out.reopen(+"")
    cli.run_collection(["init"],opts)
    p [:config,opts.config_path.exist?,cli.collection_options(["help"]).class]
    begin
      cli.run_test([],opts)
    rescue SystemExit => e
      p [:empty_command,e.status,out.string.include?("Usage")]
    end
    out.reopen(+"")
    cli.run_vendor(["--vendor-dir","copies"],opts)
    p [:vendor,out.string]
    colors = RBS::CLI::ColoredIO.new(stdout: StringIO.new)
    colors.puts("neutral")
    colors.puts_red("error")
    colors.puts_green("ok")
    p [:colors,colors.stdout.string.lines.map(&:chomp)]
  end
end
