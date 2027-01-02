# targets: Gem::Security::Policy#only_signed= Gem::Security::Policy#only_trusted= Gem::Security::Policy#verify_chain= Gem::Security::Policy#verify_data= Gem::Security::Policy#verify_root= Gem::Security::Policy#verify_signer= Gem::Security::Policy#name Gem::Security::Policy#inspect Gem::Security::Policy#to_s Gem::Security::Policy#only_signed Gem::Security::Policy#only_trusted Gem::Security::Policy#verify_chain Gem::Security::Policy#verify_data Gem::Security::Policy#verify_root Gem::Security::Policy#verify_signer Gem::Security::Policy#subject Gem::Security.alt_name_or_x509_entry Gem::Security::Policy#check_cert Gem::Security::Policy#check_chain Gem::Security::Policy#check_root Gem::Security::Policy#check_key Gem::Security::Policy#check_trust Gem::Security::Policy#verify Gem::Security::Policy#verify_signatures Gem::Request.verify_certificate Gem::Request.verify_certificate_message
require "rubygems"
require "rubygems/security"
require "rubygems/request"
require "stringio"
errors = StringIO.new
Gem::DefaultUserInteraction.ui = Gem::StreamUI.new(StringIO.new, StringIO.new, errors, false)
policy = Gem::Security::Policy.new("Example")
policy.only_signed = true
policy.only_trusted = true
policy.verify_chain = true
policy.verify_data = true
policy.verify_root = true
policy.verify_signer = true
p policy.name, policy.inspect, policy.to_s, policy.only_signed, policy.only_trusted
p policy.verify_chain, policy.verify_data, policy.verify_root, policy.verify_signer
entry = Struct.new(:extensions, :subject).new([], "sample")
p policy.subject(entry), Gem::Security.alt_name_or_x509_entry(entry, :subject)
begin
  policy.check_cert(nil, nil, Time.at(0)) # outcome Gem::Security::Exception
rescue Gem::Security::Exception => error
  p error.message
end
begin
  policy.check_chain([], Time.at(0)) # outcome Gem::Security::Exception
rescue Gem::Security::Exception => error
  p error.message
end
begin
  policy.check_root([], Time.at(0)) # outcome Gem::Security::Exception
rescue Gem::Security::Exception => error
  p error.message
end
begin
  policy.check_key(nil, nil) # outcome Gem::Security::Exception
rescue Gem::Security::Exception => error
  p error.message
end
begin
  policy.check_trust([], nil, nil) # outcome Gem::Security::Exception
rescue Gem::Security::Exception => error
  p error.message
end
begin
  policy.verify([]) # outcome Gem::Security::Exception
rescue Gem::Security::Exception => error
  p error.message
end
begin
  policy.verify_signatures(Gem::Specification.new("paper", "1"), {}, {}) # outcome Gem::Security::Exception
rescue Gem::Security::Exception => error
  p error.message
end
status = Struct.new(:error_depth, :error_string, :error, :current_cert).new(1, "example", 0, nil)
Gem::Request.verify_certificate(status) # outcome double
p errors.string.include?("example"), Gem::Request.verify_certificate_message(OpenSSL::X509::V_ERR_CERT_REJECTED, entry) # outcome double
