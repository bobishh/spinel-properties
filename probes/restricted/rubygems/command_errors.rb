# targets: Gem::GemRunner#run Gem::Commands::EnvironmentCommand#show_environment Gem::Commands::MirrorCommand#execute Gem::Commands::ServerCommand#execute Gem::Commands::ExecCommand#execute Gem::Commands::RebuildCommand#execute Gem::Commands::BuildCommand#execute Gem::Commands::FetchCommand#execute Gem::Commands::UnpackCommand#execute Gem::Commands::RdocCommand#execute Gem::Commands::PristineCommand#execute Gem::Commands::OpenCommand#execute Gem::Commands::OpenCommand#open_gem Gem::Commands::OpenCommand#open_editor
require "rubygems"
require "rubygems/command_manager"
require "rubygems/gem_runner"
require "rubygems/spec_fetcher"
require "stringio"
require "fileutils"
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
begin
  Gem::GemRunner.new.run(["\xff".b.force_encoding("UTF-8")]) # outcome Gem::OptionParser::InvalidArgument
rescue Gem::OptionParser::InvalidArgument => error
  p error.message.include?("invalid encoding")
end
p commands[:environment].show_environment.include?("GEM PATHS")
commands[:mirror].execute
commands[:server].execute
p errors.string.include?("rubygems-server"), errors.string.include?("rubygems-mirror")
begin
  commands[:exec].execute # outcome Gem::CommandLineError
rescue Gem::CommandLineError => error
  p error.message.include?("executable")
end
begin
  commands[:rebuild].execute # outcome Gem::CommandLineError
rescue Gem::CommandLineError => error
  p error.message.include?("GEM_VERSION")
end
build = commands[:build]
build.handle_options(["absent-example.gemspec"])
begin
  build.execute # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
fetch = commands[:fetch]
fetch.handle_options(["absent-example"])
begin
  fetch.execute # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
unpack = commands[:unpack]
unpack.handle_options(["absent-example"])
unpack.execute
p errors.string.include?("fetchable")
doc = commands[:rdoc]
doc.handle_options(["absent-example"])
begin
  doc.execute # outcome Gem::MissingSpecError
rescue Gem::MissingSpecError => error
  p error.name
end
pristine = commands[:pristine]
pristine.handle_options(["absent-example"])
begin
  pristine.execute # outcome Gem::Exception
rescue Gem::Exception => error
  p error.message.include?("absent-example")
end
editor = commands[:open]
editor.handle_options(["--editor", "example-edit --view", "absent-example"])
begin
  editor.execute # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
p editor.open_gem("absent-example")
def editor.system(*args)
  args
end
p editor.open_editor("fixture") # outcome double
