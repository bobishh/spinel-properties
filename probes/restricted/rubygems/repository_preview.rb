# targets: Gem::Commands::CheckCommand#doctor Gem::Commands::CleanupCommand#clean_gems Gem::Commands::CleanupCommand#execute Gem::Commands::SetupCommand#generate_default_dirs Gem::Commands::SetupCommand#generate_default_man_dir
require "rubygems"
require "rubygems/command_manager"
require "rubygems/commands/setup_command"
require "rubygems/doctor"
require "fileutils"
require "stringio"
out = StringIO.new
errors = StringIO.new
Gem::DefaultUserInteraction.ui = Gem::StreamUI.new(StringIO.new,out,errors,false)
base = File.expand_path("repo")
FileUtils.mkdir_p("repo/specifications")
FileUtils.mkdir_p("repo/cache")
File.write("repo/cache/extra.info","example")
[1,2].each do |version|
  File.write("repo/specifications/fixture-#{version}.gemspec","Gem::Specification.new('fixture','#{version}')")
end
Gem.use_paths(base,[base])
Gem::Specification.reset
manager = Gem::CommandManager.instance
check = manager[:check]
check.handle_options(["--dry-run","--doctor","--no-gems","fixture"])
raise "expected dry run" unless check.options[:dry_run] && Gem.path == [base]
check.doctor
cleanup = manager[:cleanup]
cleanup.handle_options(["--dry-run","fixture"])
raise "expected dry run" unless cleanup.options[:dryrun]
cleanup.clean_gems
cleanup.execute
p Dir.children("repo/specifications").sort,File.read("repo/cache/extra.info"),out.string.include?("Would uninstall")
setup = Gem::Commands::SetupCommand.new
setup.handle_options(["--prefix","fixture"])
p setup.generate_default_dirs.map { |path| File.basename(path) },File.basename(setup.generate_default_man_dir)
