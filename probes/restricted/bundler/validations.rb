# targets: Bundler::Thor::Base::ClassMethods#all_commands Bundler::Definition#setup_domain! Bundler::Definition#resolve_with_cache! Bundler::Definition#lock Bundler::Settings#set_command_option Bundler::CLI::Info#options Bundler::CLI::Show#options Bundler::CLI#add Bundler::CLI::Add#run Bundler::CLI#binstubs Bundler::CLI::Binstubs#run Bundler::CLI#update Bundler::CLI::Update#run Bundler::CLI#outdated Bundler::CLI::Outdated#run Bundler::CLI#remove Bundler::CLI::Remove#run Bundler::CLI#init Bundler::CLI::Init#run Bundler::CLI::Init#options Bundler::CLI#exec Bundler::CLI::Exec#run Bundler::CLI#cache Bundler::CLI#gem Bundler::CLI#install Bundler::CLI#lock Bundler::CLI::Lock#run Bundler::CLI::Lock#options Bundler::CLI#config Bundler::CLI::Config#help Bundler::CLI#plugin Bundler::CLI::Plugin#help Bundler::CLI#doctor Bundler::CLI::Doctor#help Bundler::CLI#help
ENV["BUNDLE_GEMFILE"] = File.expand_path("Gemfile")
ENV["BUNDLE_APP_CONFIG"] = File.expand_path(".bundle")
ENV["BUNDLE_USER_HOME"] = File.expand_path("user")
ENV["THOR_COLUMNS"] = "75"
File.write("Gemfile",'gem "demo", path: ".", require: false')
require "rubygems"
require "bundler"
require "bundler/cli"
require "bundler/cli/show"
require "bundler/cli/info"
require "stringio"
spec = Gem::Specification.new("demo","1.0")
spec.summary = "Demo"
spec.authors = ["Test"]
File.write("demo.gemspec",spec.to_ruby)
def Bundler.which(name)
  nil
end
def Bundler.git_present?
  false
end
def command(name,options = {})
  cli = Bundler::CLI
  result = cli.new([],options,current_command: cli.all_commands.fetch(name))
  Bundler.ui = Bundler::UI::Silent.new
  result
end
Bundler.settings.set_command_option(:auto_install,false)
Bundler.settings.set_command_option(:plugins,false)
Bundler.definition.setup_domain!(local: true)
Bundler.definition.resolve_with_cache!
Bundler.definition.lock
p [Bundler::CLI::Info.new({path: true},"demo").options,Bundler::CLI::Show.new({verbose: false},"demo").options]
begin
  command("add",strict: true,optimistic: true).add("demo") # outcome=BundlerInvalidOption
rescue Bundler::InvalidOption => e
  p e.message
end
begin
  command("binstubs",all: true).binstubs("demo") # outcome=BundlerInvalidOption
rescue Bundler::InvalidOption => e
  p e.message
end
begin
  command("update",all: true).update("demo") # outcome=BundlerInvalidOption
rescue Bundler::InvalidOption => e
  p e.message
end
begin
  command("outdated",local: true).outdated("missing") # outcome=BundlerGemNotFound
rescue Bundler::GemNotFound => e
  p e.message
end
begin
  command("remove").remove # outcome=BundlerInvalidOption
rescue Bundler::InvalidOption => e
  p e.message
end
begin
  command("init",gemfile: "Gemfile").init # outcome=SystemExit1
rescue SystemExit => e
  raise unless e.status == 1
  p [:existing_gemfile,e.status]
end
begin
  command("exec").exec # outcome=SystemExit128
rescue SystemExit => e
  raise unless e.status == 128
  p [:missing_command,e.status]
end
ARGV.replace(["cache","--path","vendor"])
begin
  command("cache").cache # outcome=BundlerInvalidOption
rescue Bundler::InvalidOption => e
  p e.message.include?("--path")
end
ARGV.replace(["gem","--rubocop","demo"])
begin
  command("gem").gem("demo") # outcome=BundlerInvalidOption
rescue Bundler::InvalidOption => e
  p e.message
end
ARGV.replace(["install","--binstubs"])
begin
  command("install").install # outcome=BundlerInvalidOption
rescue Bundler::InvalidOption => e
  p e.message
end
ARGV.clear
original = $stdout
$stdout = StringIO.new
command("lock",{"local"=>true,"remove-platform"=>[],"add-platform"=>[]}).lock
command("config").config("--help")
command("plugin").plugin("--help")
command("doctor").doctor("--help")
command("help").help("check")
text = $stdout.string
$stdout = original
p [text.include?("Writing lockfile"),text.include?("config"),text.include?("plugin"),text.include?("doctor"),text.include?("check")]
