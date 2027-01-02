# targets: Net::IMAP::SASL::AnonymousAuthenticator#anonymous_message Net::IMAP::SASL::AnonymousAuthenticator#done? Net::IMAP::SASL::AnonymousAuthenticator#initial_response? Net::IMAP::SASL::AnonymousAuthenticator#process Net::IMAP::SASL::AuthenticationExchange#authenticate Net::IMAP::SASL::AuthenticationExchange#authenticator Net::IMAP::SASL::AuthenticationExchange#done? Net::IMAP::SASL::AuthenticationExchange#mechanism Net::IMAP::SASL::AuthenticationExchange#send_initial_response? Net::IMAP::SASL::AuthenticationExchange.authenticate Net::IMAP::SASL::AuthenticationExchange.build Net::IMAP::SASL::Authenticators#add_authenticator Net::IMAP::SASL::Authenticators#authenticator Net::IMAP::SASL::Authenticators#mechanism? Net::IMAP::SASL::Authenticators#names Net::IMAP::SASL::Authenticators#new Net::IMAP::SASL::Authenticators#remove_authenticator Net::IMAP::SASL::Authenticators.normalize_name Net::IMAP::SASL::ClientAdapter#auth_capable? Net::IMAP::SASL::ClientAdapter#authenticate Net::IMAP::SASL::ClientAdapter#client Net::IMAP::SASL::ClientAdapter#command_proc Net::IMAP::SASL::ClientAdapter#drop_connection Net::IMAP::SASL::ClientAdapter#drop_connection! Net::IMAP::SASL::ClientAdapter#host Net::IMAP::SASL::ClientAdapter#port Net::IMAP::SASL::ClientAdapter#response_errors Net::IMAP::SASL::ClientAdapter#run_command Net::IMAP::SASL::ClientAdapter#sasl_ir_capable? Net::IMAP::SASL::ExternalAuthenticator#authzid Net::IMAP::SASL::ExternalAuthenticator#done? Net::IMAP::SASL::ExternalAuthenticator#initial_response? Net::IMAP::SASL::ExternalAuthenticator#process Net::IMAP::SASL::ExternalAuthenticator#username Net::IMAP::SASL::GS2Header#gs2_authzid Net::IMAP::SASL::GS2Header#gs2_cb_flag Net::IMAP::SASL::GS2Header#gs2_header Net::IMAP::SASL::GS2Header.gs2_saslname_encode Net::IMAP::SASL::ProtocolAdapters::Generic#cancel_response Net::IMAP::SASL::ProtocolAdapters::Generic#command_name Net::IMAP::SASL::ProtocolAdapters::Generic#decode Net::IMAP::SASL::ProtocolAdapters::Generic#encode Net::IMAP::SASL::ProtocolAdapters::Generic#encode_ir Net::IMAP::SASL::ProtocolAdapters::Generic#service Net::IMAP::SASL::ProtocolAdapters::IMAP#service Net::IMAP::SASL::ProtocolAdapters::POP#command_name Net::IMAP::SASL::ProtocolAdapters::POP#service Net::IMAP::SASL::ProtocolAdapters::SMTP#command_name Net::IMAP::SASL::ProtocolAdapters::SMTP#service Net::IMAP::SASLAdapter#drop_connection Net::IMAP::SASLAdapter#drop_connection! Net::IMAP::SASLAdapter#response_errors Net::IMAP::SASLAdapter#sasl_ir_capable?
require "rubygems"
require "net/imap"
require "net/imap/sasl"
require "net/imap/sasl_adapter"
require "net/imap/sasl/gs2_header"
sasl = Net::IMAP::SASL
class LocalProtocol
  def sasl_ir_capable? = true
  def auth_capable?(name) = name == "ANONYMOUS"
  def capable?(name) = name == "SASL-IR"
  def host = "example.invalid"
  def port = 143
  def drop_connection = :closed
  def drop_connection! = :terminated
  def disconnect = :disconnected
  def logout! = :logged_out
end
registry = sasl::Authenticators.new(use_defaults:false)
registry.add_authenticator("Anonymous")
p [registry.names,registry.mechanism?(:anonymous),sasl::Authenticators.normalize_name("sample_test")]
anon = registry.authenticator(:anonymous,anonymous_message:"public")
p [anon.initial_response?,anon.anonymous_message,anon.done?,anon.process(nil),anon.done?,registry.new(:anonymous).anonymous_message]
registry.remove_authenticator(:anonymous)
p registry.mechanism?(:anonymous)
external = sasl::ExternalAuthenticator.new
p [external.username,external.authzid,external.done?,external.initial_response?,external.process(nil),external.done?]
adapter = sasl::ClientAdapter.new(LocalProtocol.new) do |command, mechanism, initial=nil, &continuation|
  [command,mechanism,initial || continuation.call("")]
end
p [adapter.client.class.name,adapter.command_proc.class.name,adapter.response_errors,adapter.host,adapter.port,adapter.sasl_ir_capable?,adapter.auth_capable?("ANONYMOUS")] # outcome: double
p adapter.run_command("ANONYMOUS","=") # outcome: double
p adapter.authenticate("ANONYMOUS",sasl_ir:false) # outcome: double
exchange = sasl::AuthenticationExchange
test = exchange.build(adapter,"ANONYMOUS") # outcome: double
p [test.mechanism,test.authenticator.class.name,test.send_initial_response?,test.done?,test.authenticate,test.done?] # outcome: double
p exchange.authenticate(adapter,"ANONYMOUS","public") # outcome: double
p [adapter.drop_connection,adapter.drop_connection!] # outcome: double
imap_adapter = Net::IMAP::SASLAdapter.new(LocalProtocol.new)
p [imap_adapter.response_errors.map(&:name),imap_adapter.sasl_ir_capable?,imap_adapter.drop_connection,imap_adapter.drop_connection!] # outcome: double
protocols = sasl::ProtocolAdapters
[protocols::Generic,protocols::IMAP,protocols::POP,protocols::SMTP].each do |protocol|
  formatter = Object.new.extend(protocol)
  p [formatter.command_name,formatter.service,formatter.cancel_response,formatter.encode_ir(""),formatter.decode(formatter.encode("hello"))]
end
formatter = Struct.new(:authzid).new("a,b=c").extend(sasl::GS2Header)
p [formatter.gs2_header,formatter.gs2_cb_flag,formatter.gs2_authzid,sasl::GS2Header.gs2_saslname_encode("a,b=c")]
