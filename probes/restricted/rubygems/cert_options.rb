# targets: Gem::Commands::CertCommand#check_openssl Gem::Commands::CertCommand#execute Gem::Commands::CertCommand#certificates_matching Gem::Commands::CertCommand#build Gem::Commands::CertCommand#open_cert Gem::Commands::CertCommand#open_private_key Gem::Commands::CertCommand#load_default_cert Gem::Commands::CertCommand#load_default_key Gem::Commands::CertCommand#load_defaults Gem::Commands::CertCommand#build_key Gem::Security.create_key Gem::Request.configure_connection_for_https
require "rubygems"
require "rubygems/commands/cert_command"
require "rubygems/request"
require "stringio"
def Gem.default_cert_path
  File.expand_path("missing.cert")
end
def Gem.default_key_path
  File.expand_path("missing.key")
end
errors = StringIO.new
Gem::DefaultUserInteraction.ui = Gem::StreamUI.new(StringIO.new, StringIO.new, errors, false)
command = Gem::Commands::CertCommand.new
command.handle_options([])
p command.check_openssl, command.execute
p command.certificates_matching("paper").class.name
begin
  command.build("invalid") # outcome Gem::CommandLineError
rescue Gem::CommandLineError => error
  p error.message
end
begin
  command.open_cert("missing.cert") # outcome Gem::OptionParser::InvalidArgument
rescue Gem::OptionParser::InvalidArgument => error
  p error.message
end
begin
  command.open_private_key("missing.key") # outcome Gem::OptionParser::InvalidArgument
rescue Gem::OptionParser::InvalidArgument => error
  p error.message
end
begin
  command.load_default_cert # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
begin
  command.load_default_key # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
begin
  command.load_defaults # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
p errors.string.include?("does not exist")
command.options[:key_algorithm] = "unsupported"
begin
  command.build_key # outcome Gem::Security::Exception
rescue Gem::Security::Exception => error
  p error.message
end
begin
  Gem::Security.create_key("unsupported") # outcome Gem::Security::Exception
rescue Gem::Security::Exception => error
  p error.message
end
connection = Gem::Net::HTTP.new("example.invalid", 443, nil).freeze
begin
  Gem::Request.configure_connection_for_https(connection, []) # outcome FrozenError
rescue FrozenError => error
  p error.class.name, connection.started?
end
