# targets: Gem::Commands::UninstallCommand#execute Gem::Commands::UninstallCommand#uninstall_specific Gem::Commands::UninstallCommand#uninstall_all Gem::Commands::UninstallCommand#uninstall Gem::Commands::UninstallCommand#uninstall_gem Gem::Commands::UpdateCommand#execute Gem::Commands::UpdateCommand#update_gems Gem::Commands::UpdateCommand#update_gem Gem::Commands::UpdateCommand#preparing_gem_layout_for Gem::Commands::UpdateCommand#rubygems_target_version Gem::Commands::UpdateCommand#update_rubygems Gem::Commands::UpdateCommand#install_rubygems Gem::Commands::InstallCommand#load_hooks Gem::Commands::InstallCommand#execute Gem::Commands::InstallCommand#show_installed Gem::Commands::InstallCommand#install_gems Gem::Commands::InstallCommand#install_gem Gem::UpdateSuggestion#update_suggestion Gem::Commands::InstallCommand#install_from_gemdeps
require "rubygems"
require "rubygems/command_manager"
require "rubygems/spec_fetcher"
require "stringio"
require "fileutils"
IO::NULL = File.expand_path("resolver.log")
root = File.expand_path("fixture")
FileUtils.mkdir_p(root)
Gem.use_paths(root, [root])
Gem::Specification.reset
Gem.sources = []
Gem::SpecFetcher.fetcher = Gem::SpecFetcher.new(Gem::SourceList.from([]))
buffer = StringIO.new
errors = StringIO.new
Gem::DefaultUserInteraction.ui = Gem::StreamUI.new(StringIO.new, buffer, errors, false)
commands = Gem::CommandManager.instance
remove = commands[:uninstall]
remove.handle_options(["--install-dir", root, "absent-example"])
remove.execute
remove.uninstall_specific
raise unless Gem::Specification.reject(&:default_gem?).empty?
remove.uninstall_all
p buffer.string.include?("is not installed")
begin
  remove.uninstall("absent-example") # outcome Gem::InstallError
rescue Gem::InstallError => error
  p error.message
end
begin
  remove.uninstall_gem("absent-example") # outcome Gem::InstallError
rescue Gem::InstallError => error
  p error.message
end
update = commands[:update]
update.handle_options(["--local", "--explain", "absent-example"])
update.execute
p buffer.string.include?("Gems to update")
p update.update_gems([])
update.update_gem("absent-example")
p errors.string.include?("absent-example")
p update.preparing_gem_layout_for("4.0.0") { :ready }
update.handle_options(["--system", "4.0.0", "unexpected"])
p update.rubygems_target_version.map(&:to_s)
begin
  update.update_rubygems # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
spec = Gem::Specification.new("rubygems-update", "4.0.0")
spec.loaded_from = File.join(root, "specifications", spec.spec_name)
begin
  update.install_rubygems(spec) # outcome Errno::ENOENT
rescue Errno::ENOENT => error
  p error.class.name
end
add = commands[:install]
add.handle_options(["--local", "--explain", "absent-example"])
add.load_hooks
begin
  add.execute # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
add.show_installed
p add.install_gems
begin
  add.install_gem("absent-example", Gem::Requirement.default) # outcome Gem::UnsatisfiableDependencyError
rescue Gem::UnsatisfiableDependencyError => error
  p error.name
end
begin
  add.update_suggestion # outcome RuntimeError
rescue RuntimeError => error
  p error.message.include?("rubygems-update")
end
File.write("gem.deps.rb", "")
add.handle_options(["--local", "--explain", "--file=gem.deps.rb"])
begin
  add.install_from_gemdeps # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
