# targets: Bundler::SpecSet#[] Bundler::CLI#cli_help Bundler::Thor::Command#formatted_usage Bundler::Thor::Shell::Basic#print_table Bundler::Thor::Shell::Terminal.terminal_width Bundler::Thor::Shell::TablePrinter#print Bundler::Thor::Shell::ColumnPrinter#options Bundler::Thor::Shell::ColumnPrinter#stdout Bundler::CLI::Doctor::Diagnose#dylibs_darwin Bundler::CLI::Doctor::Diagnose#dylibs_ldd Bundler::CLI::Doctor::Diagnose#diagnose_ssl Bundler::CLI::Doctor::SSL#run Bundler::CLI::Doctor#ssl Bundler::CLI::Doctor#diagnose Bundler::CLI::Doctor::Diagnose#run Bundler::CLI::Doctor::Diagnose#check! Bundler::CLI::Doctor::Diagnose#bundles_for_gem Bundler::CLI#issue Bundler::CLI::Issue#run Bundler::CLI::Issue#doctor Bundler::CLI::Gem#run Bundler::CLI::Plugin#install Bundler::CLI#console Bundler::CLI::Console#run Bundler::SharedHelpers#set_bundle_environment
ENV["BUNDLE_GEMFILE"] = File.expand_path("Gemfile")
ENV["BUNDLE_APP_CONFIG"] = File.expand_path(".bundle")
ENV["BUNDLE_USER_HOME"] = File.expand_path("user")
ENV["THOR_COLUMNS"] = "76"
File.write("Gemfile",'gem "demo", path: ".", require: false')
require "rubygems"
require "bundler"
require "bundler/cli"
require "bundler/cli/doctor/diagnose"
require "bundler/cli/doctor/ssl"
require "bundler/cli/gem"
require "bundler/cli/console"
require "bundler/cli/plugin"
require "stringio"
require "fileutils"
spec = Gem::Specification.new("demo","1.0")
spec.summary = "Fixture"
spec.authors = ["Test"]
File.write("demo.gemspec",spec.to_ruby)
def Bundler.which(name)
  nil
end
def Bundler.git_present?
  false
end
Bundler.settings.set_command_option(:path,File.expand_path("vendor"))
Bundler.settings.set_command_option(:auto_install,false)
Bundler.settings.set_command_option(:plugins,false)
FileUtils.mkdir_p(Bundler.bundle_path)
raise unless Bundler.bundle_path.to_s.start_with?(Dir.pwd + "/")
cli = Bundler::CLI
c = cli.new([],{},current_command: cli.all_commands.fetch("cli_help"))
Bundler.ui = Bundler::UI::Silent.new
Bundler.definition.setup_domain!(local: true)
Bundler.definition.resolve_with_cache!
Bundler.definition.lock
# Render help under its real executable name.
$0 = "bundle"
stdout = $stdout
$stdout = StringIO.new
c.cli_help
text = $stdout.string
$stdout = stdout
p [text.include?("Primary commands"),text.include?("Utilities")]
diag = cli::Doctor::Diagnose.new({})
# Inject sample dependency listings instead of invoking platform commands.
class FixtureListing < Bundler::CLI::Doctor::Diagnose
  def `(command)
    return "sample.bundle:\n  sample.dylib (compatibility 1.0)\n" if command.include?("otool")
    "\tlibsample.so => sample.so (0x01)\n"
  end
end
example = FixtureListing.new({})
p [example.dylibs_darwin("demo.bundle"),example.dylibs_ldd("demo.bundle")] # outcome=test_double
# All transport checks are in-memory responses.
class Bundler::CLI::Doctor::SSL
  private
  def openssl_installed?; true; end
  def output_ssl_environment; "fixture"; end
  def bundler_connection_successful?; true; end
  def rubygem_connection_successful?; true; end
  def net_http_connection_successful?; true; end
end
diag.diagnose_ssl # outcome=test_double
cli::Doctor.new.ssl # outcome=test_double
cli::Doctor.new.diagnose
c.issue
p diag.bundles_for_gem(Bundler.definition.specs["demo"].first)
begin
  cli::Gem.new({git: false, bundle: false},"string",c).run # outcome=SystemExit1
rescue SystemExit => e
  raise unless e.status == 1
  p [:constant_exists,e.status]
end
begin
  cli::Plugin.new([],{local_git: true}).install("example") # outcome=BundlerInvalidOption
rescue Bundler::InvalidOption => e
  p e.message
end
# A non-interactive console entry returns a sentinel.
module ExampleConsole
  def self.start
    :ready
  end
end
class Bundler::CLI::Console
  def get_console(name)
    ExampleConsole
  end
end
p c.console("test") # outcome=test_double
