# targets: TypeProf::CLI::CLI#cli_options TypeProf::CLI::CLI#core_options TypeProf::CLI::CLI#find_files TypeProf::CLI::CLI#generate_config_file TypeProf::CLI::CLI#lsp_options TypeProf::CLI::CLI#run_cli TypeProf::CLI::CLI#set_profiler TypeProf::CLI::CLI#setup_rbs_collection TypeProf::LSP.load_json_with_comments
require "typeprof"
require "tmpdir"
require "stringio"
Dir.mktmpdir("tp-") do |dir|
  Dir.chdir(dir) do
    Dir.mkdir("lib")
    Dir.mkdir("sig")
    File.write("lib/demo.rb","class Demo; def value; 1; end; end")
    cli = TypeProf::CLI::CLI.new(["--no-collection","--quiet","-o","types.rbs","lib"])
    p [:options,cli.core_options[:display_indicator],cli.cli_options[:argv],cli.lsp_options]
    p [:files,cli.find_files,cli.setup_rbs_collection(:no)]
    cli.generate_config_file
    settings = TypeProf::LSP.load_json_with_comments("typeprof.conf.jsonc",symbolize_names: true)
    p [:configuration,settings.keys.sort]
    cli.set_profiler { p [:profile,cli.cli_options[:stackprof]] }
    begin
      cli.setup_rbs_collection("missing.yaml")
    rescue OptionParser::InvalidOption => e
      p [:invalid,e.class]
    end
    cli.run_cli
    cli.cli_options[:output].close
    p [:inferred,File.read("types.rbs")]
  end
end
