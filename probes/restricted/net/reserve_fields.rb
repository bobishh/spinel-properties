# targets: Net::IMAP::SASL::CramMD5Authenticator#initial_response? Net::IMAP::SASL::CramMD5Authenticator#done? Net::IMAP::SASL::LoginAuthenticator#initial_response? Net::IMAP::SASL::LoginAuthenticator#done? Net::IMAP::SASL::DigestMD5Authenticator#username Net::IMAP::SASL::DigestMD5Authenticator#authcid Net::IMAP::SASL::DigestMD5Authenticator#password Net::IMAP::SASL::DigestMD5Authenticator#authzid Net::IMAP::SASL::DigestMD5Authenticator#realm Net::IMAP::SASL::DigestMD5Authenticator#host Net::IMAP::SASL::DigestMD5Authenticator#service Net::IMAP::SASL::DigestMD5Authenticator#service_name Net::IMAP::SASL::DigestMD5Authenticator#digest_uri Net::IMAP::SASL::DigestMD5Authenticator#sparams Net::IMAP::SASL::DigestMD5Authenticator#charset Net::IMAP::SASL::DigestMD5Authenticator#nonce Net::IMAP::SASL::DigestMD5Authenticator#qop Net::IMAP::SASL::DigestMD5Authenticator#initial_response? Net::IMAP::SASL::DigestMD5Authenticator#done? Net::IMAP::SASL::OAuthAuthenticator#username Net::IMAP::SASL::OAuthAuthenticator#authzid Net::IMAP::SASL::OAuthAuthenticator#host Net::IMAP::SASL::OAuthAuthenticator#port Net::IMAP::SASL::OAuthAuthenticator#path Net::IMAP::SASL::OAuthAuthenticator#mthd Net::IMAP::SASL::OAuthAuthenticator#post Net::IMAP::SASL::OAuthAuthenticator#qs Net::IMAP::SASL::OAuthAuthenticator#query Net::IMAP::SASL::OAuthAuthenticator#last_server_response Net::IMAP::SASL::OAuthAuthenticator#done? Net::IMAP::SASL::OAuthBearerAuthenticator#oauth2_token Net::IMAP::SASL::OAuthBearerAuthenticator#secret Net::IMAP::SASL::OAuthBearerAuthenticator#initial_response? Net::IMAP::SASL::OAuthAuthenticator#authorization Net::IMAP::SASL::ScramAuthenticator#authcid Net::IMAP::SASL::ScramAuthenticator#username Net::IMAP::SASL::ScramAuthenticator#authzid Net::IMAP::SASL::ScramAuthenticator#password Net::IMAP::SASL::ScramAuthenticator#secret Net::IMAP::SASL::ScramAuthenticator#min_iterations Net::IMAP::SASL::ScramAuthenticator#max_iterations Net::IMAP::SASL::ScramAuthenticator#cnonce Net::IMAP::SASL::ScramAuthenticator#snonce Net::IMAP::SASL::ScramAuthenticator#salt Net::IMAP::SASL::ScramAuthenticator#iterations Net::IMAP::SASL::ScramAuthenticator#server_error Net::IMAP::SASL::ScramAuthenticator#done?
require "rubygems"
require "net/imap"
require "net/imap/sasl"
sasl = Net::IMAP::SASL
cram = sasl::CramMD5Authenticator.new(warn_deprecation: false)
login = sasl::LoginAuthenticator.new(warn_deprecation: false)
p [cram.initial_response?, cram.done?, login.initial_response?, login.done?]
digest = sasl::DigestMD5Authenticator.new("", "", "", warn_deprecation: false,
  realm: "fixture", host: "mail.invalid", service_name: "example.invalid")
p [digest.username, digest.authcid, digest.password.empty?, digest.authzid]
p [digest.realm, digest.host, digest.service, digest.service_name, digest.digest_uri]
p [digest.sparams, digest.charset, digest.nonce, digest.qop, digest.initial_response?, digest.done?]
bearer = sasl::OAuthBearerAuthenticator.new("", "", host: "mail.invalid",
  port: 42, mthd: "GET", path: "/", post: "", query: "a=b")
p [bearer.username, bearer.authzid, bearer.host, bearer.port, bearer.path, bearer.mthd]
p [bearer.post, bearer.qs, bearer.query, bearer.last_server_response, bearer.done?]
p [bearer.oauth2_token.empty?, bearer.secret.empty?, bearer.initial_response?]
begin
  sasl::OAuthAuthenticator.new.authorization # outcome=RuntimeError
rescue RuntimeError => e
  raise unless e.message.include?("subclass")
  p e.message
else
  raise "abstract method accepted"
end
scram = sasl::ScramAuthenticator.new("", "", cnonce: "fixture")
p [scram.authcid, scram.username, scram.authzid, scram.password.empty?, scram.secret.empty?]
p [scram.min_iterations, scram.max_iterations, scram.cnonce, scram.snonce]
p [scram.salt, scram.iterations, scram.server_error, scram.done?]
