# targets: Gem::Commands::SetupCommand#defaults_str Gem::Commands::SetupCommand#description Gem::Commands::GenerateIndexCommand.new Gem::Commands::HelpCommand#execute Gem::Commands::HelpCommand#show_commands Gem::Commands::HelpCommand#show_command_help Gem::Commands::EnvironmentCommand#execute Gem::Commands::EnvironmentCommand#add_path Gem::Commands::OpenCommand#get_env_editor Gem::Commands::OpenCommand#editor_command Gem::DependencyList.from_specs Gem::Commands::LockCommand#complain Gem::Commands::LockCommand#spec_path Gem::Commands::LockCommand#execute Gem::QueryUtils#execute Gem::Commands::ContentsCommand#execute Gem::Commands::ContentsCommand#specification_directories Gem::Commands::ContentsCommand#path_description Gem::Commands::ContentsCommand#gem_names Gem::Commands::ContentsCommand#spec_for Gem::Commands::ContentsCommand#files_in Gem::Commands::ContentsCommand#files_in_gem Gem::Commands::ContentsCommand#files_in_default_gem Gem::Commands::ContentsCommand#show_files Gem::Commands::ContentsCommand#gem_contents Gem::Commands::ContentsCommand#gem_install_dir Gem::Commands::DependencyCommand#ensure_local_only_reverse_dependencies Gem::Commands::DependencyCommand#fetch_specs Gem::Commands::DependencyCommand#ensure_specs Gem::Commands::DependencyCommand#display_pipe Gem::Commands::DependencyCommand#reverse_dependencies Gem::Commands::DependencyCommand#display_readable Gem::Commands::DependencyCommand#find_reverse_dependencies Gem::Commands::DependencyCommand#print_dependencies Gem::Commands::DependencyCommand#execute Gem::Commands::WhichCommand#find_paths Gem::Commands::WhichCommand#execute Gem::Commands::SourcesCommand#normalize_source_uri Gem::Commands::SourcesCommand#list? Gem::Commands::SourcesCommand#check_rubygems_https Gem::Commands::SourcesCommand#check_typo_squatting Gem::Commands::SourcesCommand#list Gem::Commands::SourcesCommand#execute
require "rubygems"
require "rubygems/command_manager"
require "rubygems/commands/setup_command"
require "rubygems/commands/generate_index_command"
require "rubygems/dependency_list"
require "stringio"
require "fileutils"
buffer = StringIO.new
errors = StringIO.new
Gem::DefaultUserInteraction.ui = Gem::StreamUI.new(StringIO.new,buffer,errors,false)
manager = Gem::CommandManager.instance
setup = Gem::Commands::SetupCommand.new
p setup.defaults_str,setup.description.include?("RubyGems"),Gem::Commands::GenerateIndexCommand.new.command
help = manager[:help]
help.handle_options(["examples"])
help.execute
help.show_commands
help.show_command_help("which")
p buffer.string.include?("GEM commands")
env = manager[:environment]
env.handle_options(["version"])
env.execute
paths = +""
env.add_path(paths,["a","b"])
p paths
open_command = manager[:open]
ENV["GEM_EDITOR"] = "fixture --example"
p open_command.editor_command(open_command.get_env_editor)
FileUtils.mkdir_p("gems/fixture-1/lib")
FileUtils.mkdir_p("specifications")
File.write("gems/fixture-1/lib/sample.rb","")
File.write("specifications/fixture-1.gemspec",'Gem::Specification.new("fixture","1") { |s| s.add_dependency("sample_dep",">=2") }')
Gem.use_paths(Dir.pwd,[Dir.pwd])
Gem::Specification.reset
spec = Gem::Specification.find_by_name("fixture")
p Gem::DependencyList.from_specs.find_name("fixture-1").name
lock = manager[:lock]
lock.handle_options(["fixture-1"])
lock.complain("missing")
p File.basename(lock.spec_path("fixture-1"))
lock.execute
query = manager[:list]
query.handle_options(["--local","--exact","fixture"])
query.execute
contents = manager[:contents]
contents.handle_options(["fixture"])
contents.execute
p contents.specification_directories.length,contents.path_description([]),contents.gem_names,contents.spec_for("fixture").name
p contents.files_in(spec).map(&:last),contents.files_in_gem(spec).map(&:last)
bin = Gem::Specification.new("binfixture","1")
bin.files = ["bin/example"]
p contents.files_in_default_gem(bin).map(&:last)
contents.show_files(contents.files_in(spec))
p contents.gem_contents("fixture"),contents.gem_install_dir("fixture")
deps = manager[:dependency]
deps.handle_options(["--local","fixture"])
deps.ensure_local_only_reverse_dependencies
specs = deps.fetch_specs(/fixture/,Gem::Requirement.default,false)
deps.ensure_specs(specs)
deps.display_pipe(specs)
deps.display_readable(specs,deps.reverse_dependencies(specs))
p deps.find_reverse_dependencies(spec),deps.print_dependencies(spec)
deps.execute
which = manager[:which]
which.handle_options(["sample"])
$LOAD_PATH.unshift("gems/fixture-1/lib")
p which.find_paths("sample",["gems/fixture-1/lib"])
which.execute
p buffer.string.include?("fixture-1")
sources = manager[:sources]
sources.handle_options([])
url = "https://example.invalid/repo"
p sources.normalize_source_uri(url),sources.list?
sources.check_rubygems_https(url)
sources.check_typo_squatting(Gem::Source.new(url))
sources.list
sources.execute
p buffer.string.include?("SOURCES")
