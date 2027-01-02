# targets: Bundler::CLI.all_aliases Bundler::CLI.aliases_for Bundler::CLI.default_command Bundler::CLI.source_root Bundler::CLI.reformatted_help_args Bundler::CLI.invalid_ext_value? Bundler::CLI.check_invalid_ext_option Bundler::CLI.handle_no_command_error Bundler::SharedHelpers#filesystem_access Bundler::SharedHelpers#in_bundle? Bundler::CLI.start Bundler::Thor::Base.shell Bundler::CLI.dispatch Bundler::Thor.map Bundler::Thor::Command#hidden? Bundler::Thor.stop_on_unknown_option? Bundler::Thor::Base::ClassMethods#class_options Bundler::Thor.disable_required_check? Bundler::Thor::Options#check_exclusive! Bundler::Thor::Options#check_at_least_one! Bundler::Thor.check_unknown_options? Bundler::Thor::Base::ClassMethods#check_unknown_options Bundler::Thor::Base::ClassMethods#strict_args_position? Bundler::Thor::Options#remaining Bundler::Thor::Base::ClassMethods#arguments Bundler::Thor::Arguments#parse Bundler::Thor::Arguments#remaining Bundler::Thor::Shell::Basic#base Bundler::Thor::Shell::Basic#base= Bundler::Thor::Actions#destination_root= Bundler::SelfManager#restart_with_locked_bundler_if_needed Bundler::SharedHelpers#default_lockfile Bundler::SharedHelpers#default_gemfile Bundler::Thor::Base.shell= Bundler::Thor::Invocation#invoke_command Bundler::Thor::Command#run Bundler::CLI#version Bundler::Thor::Shell::Basic#say Bundler::Thor::Shell::Color#set_color Bundler::CLI#viz Bundler::SharedHelpers#feature_removed! Bundler::CLI#inject Bundler::CLI::Add#options Bundler::CLI::Add#gems Bundler::CLI::Add#version Bundler::CLI::Binstubs#gems Bundler::CLI::Binstubs#options Bundler::CLI::Update#options Bundler::CLI::Update#gems Bundler::CLI::Cache#options Bundler::CLI::Clean#options Bundler::CLI::Install#options Bundler::CLI::Open#name Bundler::CLI::Open#options Bundler::CLI::Open#path Bundler::CLI::Open#editor_command Bundler::CLI#open Bundler::CLI::Open#run Bundler::CLI::Console#options Bundler::CLI::Console#group Bundler::CLI::Console#get_console Bundler::CLI::Console#get_constant Bundler::CLI::Exec#cmd Bundler::CLI::Exec#args Bundler::CLI::Exec#options Bundler::CLI::Gem#gem_name Bundler::CLI::Gem#extension Bundler::CLI::Gem#name Bundler::CLI::Gem#options Bundler::CLI::Gem#target Bundler::CLI::Gem#thor Bundler::CLI::Common.patch_level_options Bundler::CLI::Outdated#outdated_gems= Bundler::CLI::Outdated#filter_options_patch Bundler::CLI::Outdated#gems Bundler::CLI::Outdated#options Bundler::CLI::Outdated#options_include_groups Bundler::CLI::Outdated#outdated_gems Bundler::CLI::Outdated#sources Bundler::CLI::Outdated#strict Bundler::CLI::Show#latest_specs Bundler::CLI::Doctor::Diagnose#options Bundler::CLI::Doctor::Diagnose#ldd_available? Bundler::CLI::Doctor::Diagnose#otool_available? Bundler::CLI::Doctor::Diagnose#dylibs Bundler::CLI::Doctor::SSL#options Bundler::CLI::Doctor::SSL::Explanation#explain_bundler_or_rubygems_error Bundler::CLI::Doctor::SSL::Explanation#explain_net_http_error Bundler::CLI::Doctor::SSL::Explanation#summarize
require "rubygems"
require "bundler"
require "bundler/cli"
require "bundler/cli/add"
require "bundler/cli/binstubs"
require "bundler/cli/cache"
require "bundler/cli/clean"
require "bundler/cli/console"
require "bundler/cli/exec"
require "bundler/cli/doctor/diagnose"
require "bundler/cli/doctor/ssl"
require "bundler/cli/gem"
require "bundler/cli/open"
require "bundler/cli/outdated"
require "bundler/cli/show"
require "bundler/cli/update"
require "stringio"
ENV["THOR_COLUMNS"] = "80"
File.write("Gemfile","gem 'example'")
cli = Bundler::CLI
# Skip all external commands when inspecting CLI argument handling.
def Bundler.which(name)
  nil
end
Bundler.ui = Bundler::UI::Silent.new
p [cli.all_aliases["i"],cli.aliases_for("version"),cli.default_command,File.basename(cli.source_root),cli.reformatted_help_args(["check","--help"]),cli.invalid_ext_value?(["--ext","rust"])]
begin
  cli.check_invalid_ext_option(["--ext","bogus"]) # outcome=BundlerInvalidOption
rescue Bundler::InvalidOption => err
  p err.class.name
end
begin
  cli.handle_no_command_error("unknown-fixture-command") # outcome=ThorUndefinedCommandError
rescue Bundler::Thor::UndefinedCommandError => e
  p e.command
end
cli.start(["version"])
instance = cli.new([],{},current_command: cli.all_commands.fetch("version"))
Bundler.ui = Bundler::UI::Silent.new
begin
  instance.viz # outcome=BundlerRemovedError
rescue Bundler::RemovedError => err
  p err.class.name
end
begin
  instance.inject("sample","1") # outcome=BundlerRemovedError
rescue Bundler::RemovedError => err
  p err.class.name
end
add = cli::Add.new({group: "dev,test",version: "~> 1, < 2"},["example"])
p [add.options,add.gems,add.version]
flags = {local: true}
update = cli::Update.new(flags,["example"])
bin = cli::Binstubs.new(flags,["example"])
p [bin.gems,bin.options,update.options,update.gems,cli::Cache.new(flags).options,cli::Clean.new({"dry-run"=>true}).options,cli::Install.new(flags).options]
open_cmd = cli::Open.new({path: "lib"},"example")
p [open_cmd.name,open_cmd.options,open_cmd.path,open_cmd.editor_command('editor "a b"')]
raise if %w[BUNDLER_EDITOR VISUAL EDITOR].any? { |key| ENV[key] }
instance.open("example")
console = cli::Console.new({},"test")
p [console.options,console.group,console.get_console("irb").name,console.get_constant("irb").name]
exec_cmd = cli::Exec.new(Bundler::Thor::CoreExt::HashWithIndifferentAccess.new(keep_file_descriptors: true),["example","info"])
p [exec_cmd.cmd,exec_cmd.args,exec_cmd.options]
new_gem = cli::Gem.new({ext: "c",git: false},"widget",instance)
p [new_gem.extension,new_gem.name,new_gem.gem_name,new_gem.options,new_gem.target.basename.to_s,new_gem.thor == instance]
outdated = cli::Outdated.new({"filter-patch"=>true,"groups"=>true,source: "demo"},["example"])
outdated.outdated_gems = ["example"]
p [outdated.filter_options_patch,outdated.gems,outdated.options,outdated.options_include_groups,outdated.outdated_gems,outdated.sources,outdated.strict]
p cli::Show.new({},"example").latest_specs
diag = cli::Doctor::Diagnose.new({quiet: true})
p [diag.options,diag.ldd_available?,diag.otool_available?,diag.dylibs("fixture.bundle")]
ssl = cli::Doctor::SSL
explanation = ssl::Explanation
err = RuntimeError.new("read server hello A")
p [ssl.new({host: "example.invalid"}).options,explanation.explain_bundler_or_rubygems_error(err),explanation.explain_net_http_error(err,"example.invalid","TLS1_3"),explanation.summarize(true,true,"example.invalid")]
