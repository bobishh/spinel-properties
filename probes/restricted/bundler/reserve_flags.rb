# targets: Bundler::CLI::Plugin#uninstall Bundler::SelfManager#install_locked_bundler_and_restart_with_it_if_needed Bundler::SelfManager#update_bundler_and_restart_with_it_if_needed Bundler::CLI::Install#run Bundler::CLI::Cache#run Bundler::CLI#install_or_cli_help Bundler::CLI#pristine Bundler::CLI::Pristine#run Bundler::Thor::Runner#install
require "rubygems"
require "bundler"
require "bundler/cli"
require "bundler/cli/pristine"
require "bundler/cli/plugin"
require "bundler/cli/cache"
require "bundler/cli/install"
require "bundler/vendor/thor/lib/thor/runner"
File.write("Gemfile","")
ENV["THOR_COLUMNS"] = "80"
cli = Bundler::CLI
instance = cli.new([],{},current_command: cli.all_commands.fetch("version"))
Bundler.ui = Bundler::UI::Silent.new
p cli::Plugin.new.uninstall
Bundler.settings.temporary(version: "system", frozen: true, silence_root_warning: true) do
  raise if Bundler.default_lockfile.exist?
  raise unless Bundler.frozen_bundle?
  p Bundler.self_manager.install_locked_bundler_and_restart_with_it_if_needed
  begin
    Bundler.self_manager.update_bundler_and_restart_with_it_if_needed("not-a-version") # outcome=BadRequirementError
  rescue Gem::Requirement::BadRequirementError => e
    p e.class
  else
    raise "invalid requirement accepted"
  end
  begin
    cli::Install.new({local: true}).run # outcome=ProductionError
  rescue Bundler::ProductionError => e
    p e.class
  else
    raise "missing lockfile accepted"
  end
  begin
    cli::Cache.new({local: true}).run # outcome=ProductionError
  rescue Bundler::ProductionError => e
    p e.class
  else
    raise "missing lockfile accepted"
  end
  begin
    instance.install_or_cli_help # outcome=ProductionError
  rescue Bundler::ProductionError => e
    p e.class
  else
    raise "missing lockfile accepted"
  end
end
File.write("Gemfile.lock", "GEM\n  specs:\n\nPLATFORMS\n  ruby\n\nDEPENDENCIES\n")
raise unless Bundler.locked_gems && Bundler.locked_gems.specs.empty?
begin
  instance.pristine("absent") # outcome=GemNotFound
rescue Bundler::GemNotFound => e
  p e.class
else
  raise "unlisted package accepted"
end
begin
  cli::Pristine.new(["absent"]).run # outcome=GemNotFound
rescue Bundler::GemNotFound => e
  p e.class
else
  raise "unlisted package accepted"
end
File.write("Thorfile", "")
begin
  Bundler::Thor::Runner.new.install(".") # outcome=ThorError
rescue Bundler::Thor::Error => e
  p e.message
else
  raise "missing main.thor accepted"
end
