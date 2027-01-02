# targets: Gem::Commands::SetupCommand#files_in Gem::Validator#alien Gem::Doctor#gem_repository? Gem::Doctor#installed_specs Gem::Doctor#doctor_child Gem::Doctor#doctor_children Gem::Doctor#doctor Gem::Commands::CheckCommand#check_gems Gem::Commands::CheckCommand#execute Gem::Commands::CleanupCommand#get_primary_gems Gem::Commands::CleanupCommand#get_candidate_gems Gem::Commands::CleanupCommand#get_gems_to_cleanup Gem::Commands::OpenCommand#spec_for Gem::Commands::UnpackCommand#find_in_cache Gem::Commands::UnpackCommand#get_path Gem::Commands::SpecificationCommand#execute Gem::Commands::FetchCommand#check_version Gem::Commands::InstallCommand#check_version Gem::Commands::UninstallCommand#check_version Gem::Commands::InstallCommand#installed_specs Gem::Commands::InstallCommand#show_install_errors Gem::UpdateSuggestion#eligible_for_update? Gem::Commands::UpdateCommand#check_update_arguments Gem::Commands::UpdateCommand#check_latest_rubygems Gem::Commands::UpdateCommand#check_oldest_rubygems Gem::Commands::UpdateCommand#update_rubygems_arguments Gem::Commands::UpdateCommand#updated Gem::Commands::UpdateCommand#installer Gem::Commands::UpdateCommand#highest_installed_gems Gem::Commands::UpdateCommand#fetch_remote_gems Gem::Commands::UpdateCommand#highest_remote_name_tuple Gem::Commands::UpdateCommand#which_to_update Gem::Commands::DependencyCommand#fetch_remote_specs Gem::Commands::OutdatedCommand#execute
require "rubygems"
require "rubygems/command_manager"
require "rubygems/commands/setup_command"
require "rubygems/validator"
require "rubygems/doctor"
require "rubygems/spec_fetcher"
require "rubygems/update_suggestion"
require "stringio"
require "fileutils"
out = StringIO.new
errors = StringIO.new
Gem::DefaultUserInteraction.ui = Gem::StreamUI.new(StringIO.new,out,errors,false)
FileUtils.mkdir_p("repo/specifications")
FileUtils.mkdir_p("repo/cache")
File.write("repo/cache/extra.info","example")
[1,2].each do |version|
  File.write("repo/specifications/fixture-#{version}.gemspec","Gem::Specification.new('fixture','#{version}')")
end
base = File.expand_path("repo")
Gem.use_paths(base,[base])
Gem::Specification.reset
manager = Gem::CommandManager.instance
setup = Gem::Commands::SetupCommand.new
p setup.files_in("repo/specifications").sort
p Gem::Validator.new.alien(["fixture"]).keys.sort
doctor = Gem::Doctor.new(base,true)
p doctor.gem_repository?,doctor.installed_specs.grep(/^fixture-/).sort
doctor.doctor_child("cache",".gem")
doctor.doctor_children
doctor.doctor
p out.string.include?("extra.info"),File.read("repo/cache/extra.info")
check = manager[:check]
check.handle_options(["--dry-run","fixture"])
check.check_gems
check.execute
cleanup = manager[:cleanup]
cleanup.handle_options(["--dry-run","fixture"])
cleanup.get_primary_gems
p cleanup.get_candidate_gems.map(&:full_name).sort,cleanup.get_gems_to_cleanup.map(&:full_name)
p manager[:open].spec_for("fixture").name
unpack = manager[:unpack]
p unpack.find_in_cache("absent.gem"),unpack.get_path(Gem::Dependency.new("fixture.gem"))
show = manager[:specification]
show.handle_options(["--local","fixture","name"])
show.execute
p out.string.include?("fixture")
[manager[:fetch],manager[:install],manager[:uninstall]].each do |cmd|
  cmd.handle_options(["--version","1","fixture"])
  cmd.check_version
  cmd.handle_options(["--version","1","one","two"])
  begin
    cmd.check_version
  rescue Gem::SystemExitException => ex
    p cmd.command,ex.exit_code
  end
end
p manager[:install].installed_specs
src = Gem::Source.new("https://example.invalid/")
problem = Gem::SourceFetchProblem.new(src,Gem::RemoteFetcher::FetchError.new("unavailable",src.uri))
manager[:install].show_install_errors([problem])
p errors.string.include?("unavailable")
ENV["RUBYGEMS_PREVENT_UPDATE_SUGGESTION"] = "1"
p Object.new.extend(Gem::UpdateSuggestion).eligible_for_update?
update = manager[:update]
update.handle_options(["--system","4.5"])
update.check_update_arguments
update.check_latest_rubygems(Gem::Version.new("4.5"))
update.check_oldest_rubygems(Gem::Version.new("4.5"))
p update.update_rubygems_arguments.include?("--previous-version"),update.updated,update.installer,update.highest_installed_gems["fixture"].version.to_s
Gem::SpecFetcher.fetcher = Gem::SpecFetcher.new(Gem::SourceList.from([]))
sample = Gem::Specification.find_by_name("fixture")
p update.fetch_remote_gems(sample),update.highest_remote_name_tuple(sample),update.which_to_update({"fixture"=>sample},["fixture"])
p manager[:dependency].fetch_remote_specs(/fixture/,Gem::Requirement.default,false)
manager[:outdated].execute
p File.read("repo/cache/extra.info")
