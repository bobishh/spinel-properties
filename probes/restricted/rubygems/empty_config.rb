# targets: Gem::StreamUI#require_io_console Gem::StreamUI#_gets_noecho Gem::StreamUI#ask_for_password Gem::Commands::SignoutCommand#execute Gem::ConfigFile#check_credentials_permissions Gem::ConfigFile#load_api_keys Gem::ConfigFile#api_keys Gem::ConfigFile#rubygems_api_key Gem::ConfigFile#rubygems_api_key= Gem::ConfigFile#set_api_key Gem::GemcutterUtilities#host= Gem::GemcutterUtilities#scope= Gem::GemcutterUtilities#otp Gem::GemcutterUtilities#api_key Gem::GemcutterUtilities#webauthn_enabled? Gem::UserInteraction#ask_for_password Gem::GemcutterUtilities#set_api_key Gem::ConfigFile#unset_api_key! Gem::GemcutterUtilities#mfa_unauthorized? Gem::GemcutterUtilities#with_response Gem::GemcutterUtilities#verify_api_key Gem::GemcutterUtilities#rubygems_api_request Gem::Net::HTTPHeader#basic_auth Gem::Net::HTTPHeader#proxy_basic_auth
ENV.delete("GEM_HOST_API_KEY")
ENV.delete("GEM_HOST_OTP_CODE")
require "rubygems"
require "rubygems/command_manager"
require "rubygems/vendored_net_http"
require "stringio"
config = Gem::ConfigFile.new(["--config-file", File.expand_path("fixture.yml")])
def config.credentials_path
  File.expand_path("sample/empty.yml")
end
Gem.configuration = config
messages = StringIO.new
errors = StringIO.new
input = StringIO.new
def input.noecho
  yield
end
ui = Gem::StreamUI.new(input, messages, errors, false)
Gem::DefaultUserInteraction.ui = ui
p ui.require_io_console, ui._gets_noecho, ui.ask_for_password("empty input")
commands = Gem::CommandManager.instance
commands[:signout].execute
p errors.string.include?("not currently signed in")
p config.check_credentials_permissions
config.load_api_keys
p config.api_keys.empty?, config.rubygems_api_key.nil?
config.rubygems_api_key = nil
config.set_api_key("fixture", nil)
p config.api_keys.key?("fixture")
host = "https://example.invalid"
owner = commands[:owner]
owner.handle_options([])
owner.host = host
owner.scope = :index_rubygems
p owner.otp.nil?, owner.api_key.nil?, owner.webauthn_enabled?, owner.ask_for_password("empty input")
owner.set_api_key(host, nil)
p config.api_keys.key?(host), config.unset_api_key!, File.exist?(config.credentials_path)
response = Gem::Net::HTTPOK.new("1.1", "200", "OK")
p owner.mfa_unauthorized?(response)
owner.with_response(response) { |reply| p reply.code }
begin
  owner.verify_api_key(:absent) # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code
end
begin
  owner.rubygems_api_request(:get, "example", host, "https://other.invalid") # outcome Gem::SystemExitException
rescue Gem::SystemExitException => error
  p error.exit_code, errors.string.include?("is not allowed")
end
request = Gem::Net::HTTP::Get.new("/")
request.basic_auth("", "")
request.proxy_basic_auth("", "")
p request.key?("Authorization"), request.key?("Proxy-Authorization")
