# targets: Gem::Commands::OwnerCommand#add_owners Gem::Commands::OwnerCommand#remove_owners Gem::Commands::OwnerCommand#manage_owners Gem::Commands::OwnerCommand#execute Gem::GemcutterUtilities#sign_in Gem::GemcutterUtilities#update_scope Gem::Commands::SigninCommand#execute Gem::Commands::YankCommand#execute Gem::Commands::YankCommand#yank_gem Gem::Commands::PushCommand#execute Gem::Commands::PushCommand#send_gem Gem::Commands::OwnerCommand#show_owners
ENV.delete("GEM_HOST_API_KEY")
require "rubygems"
require "rubygems/command_manager"
require "rubygems/vendored_net_http"
require "stringio"
Gem.configuration = Gem::ConfigFile.new(["--config-file", File.expand_path("fixture.yml")])
config = Gem.configuration
def config.credentials_path
  File.expand_path("missing.yml")
end
messages = StringIO.new
errors = StringIO.new
Gem::DefaultUserInteraction.ui = Gem::StreamUI.new(StringIO.new, messages, errors, false)
commands = Gem::CommandManager.instance
owner = commands[:owner]
owner.handle_options(["--key", "absent"])
p owner.add_owners("fixture", []), owner.remove_owners("fixture", []), owner.manage_owners(:post, "fixture", [])
begin
  owner.execute # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
begin
  owner.sign_in # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
def owner.ask(question)
  raise EOFError, "no input"
end
begin
  owner.update_scope(:index_rubygems) # outcome EOFError
rescue EOFError => error
  p error.message
end
signin = commands[:signin]
signin.handle_options([])
signin.options[:key] = :absent
begin
  signin.execute # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
yank = commands[:yank]
yank.handle_options(["--key", "absent"])
begin
  yank.execute # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
begin
  yank.yank_gem("1", nil) # outcome Gem::CommandLineError
rescue Gem::CommandLineError => error
  p error.message.include?("specify a gem name")
end
push = commands[:push]
push.handle_options([])
begin
  push.execute # outcome Gem::CommandLineError
rescue Gem::CommandLineError => error
  p error.message.include?("specify a gem name")
end
File.binwrite("empty.gem", "\0" * 1024)
begin
  push.send_gem("empty.gem") # outcome Gem::Package::FormatError
rescue Gem::Package::FormatError => error
  p error.message
end
fetcher = Gem::RemoteFetcher.fetcher
def fetcher.request(*args)
  response = Gem::Net::HTTPOK.new("1.1", "200", "OK")
  response.instance_variable_set(:@read, true)
  response.body = "--- []\n"
  response
end
owner.show_owners("fixture") # outcome double
p messages.string.include?("Owners for gem: fixture")
