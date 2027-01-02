# targets: Net::IMAP.saslprep Net::IMAP::Authenticators#add_authenticator Net::IMAP::Authenticators#authenticator Net::IMAP::Config::AttrInheritance.attr_accessor Net::IMAP::Config::AttrTypeCoercion.attr_accessor Net::IMAP::Config::AttrVersionDefaults#attr_accessor Net::IMAP::Config::AttrVersionDefaults.compile_default! Net::IMAP::Config::AttrVersionDefaults.compile_version_defaults! Net::IMAP::SASL.add_authenticator Net::IMAP::SASL.authenticator Net::IMAP::SASL.authenticators Net::IMAP::SASL.saslprep Net::IMAP::SASL::AuthenticationIncomplete#response Net::IMAP::SASL::PlainAuthenticator#authcid Net::IMAP::SASL::PlainAuthenticator#authzid Net::IMAP::SASL::PlainAuthenticator#done? Net::IMAP::SASL::PlainAuthenticator#initial_response? Net::IMAP::SASL::PlainAuthenticator#password Net::IMAP::SASL::PlainAuthenticator#process Net::IMAP::SASL::PlainAuthenticator#secret Net::IMAP::SASL::PlainAuthenticator#username Net::IMAP::SASL::XOAuth2Authenticator#authzid Net::IMAP::SASL::XOAuth2Authenticator#done? Net::IMAP::SASL::XOAuth2Authenticator#initial_response? Net::IMAP::SASL::XOAuth2Authenticator#oauth2_token Net::IMAP::SASL::XOAuth2Authenticator#process Net::IMAP::SASL::XOAuth2Authenticator#secret Net::IMAP::SASL::XOAuth2Authenticator#username
require "net/imap"
imap = Net::IMAP
config = imap::Config
p [config.default.frozen?, config.default.open_timeout,
   config.new(open_timeout: "8").open_timeout, config[0.0].open_timeout]
sasl = imap::SASL
p [imap.saslprep("ab\u00adcd"), sasl.saslprep("a\u00a0b"), sasl.authenticators.class]
imap.add_authenticator("SAMPLE", sasl::PlainAuthenticator)
sasl.add_authenticator("EXAMPLE", sasl::PlainAuthenticator)
plain = imap.authenticator("SAMPLE", "example", "demo", authzid: "sample")
token = sasl.authenticator("XOAUTH2", "sample", "example")
p [plain.username, plain.authcid, plain.password == plain.secret, token.oauth2_token == token.secret]
[plain, token].each do |value|
  p [value.class, value.authzid, value.username, value.initial_response?, value.done?,
     value.process("").bytesize, value.done?]
end
p sasl::AuthenticationIncomplete.new(:sample).response
