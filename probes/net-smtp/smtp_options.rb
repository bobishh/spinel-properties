# targets: Net::SMTP#tls? Net::SMTP#ssl? Net::SMTP#tls_verify Net::SMTP#tls_verify= Net::SMTP#tls_hostname Net::SMTP#tls_hostname= Net::SMTP#ssl_context_params Net::SMTP#ssl_context_params= Net::SMTP#capable_starttls? Net::SMTP#starttls? Net::SMTP#starttls_auto? Net::SMTP#starttls_always? Net::SMTP#enable_starttls Net::SMTP#enable_starttls_auto Net::SMTP#enable_ssl Net::SMTP#enable_tls
require "net/smtp"

client = Net::SMTP.new("mail.invalid")
p [:default, client.started?, client.tls?, client.ssl?, client.tls_hostname, client.tls_verify, client.ssl_context_params]
p [:policy, client.capable_starttls?, client.starttls?, client.starttls_auto?, client.starttls_always?]
client.tls_hostname = client.address
client.tls_verify = true
client.ssl_context_params = {}
p [:options, client.tls_hostname, client.tls_verify, client.ssl_context_params]
client.enable_starttls_auto
p [:auto, client.starttls?, client.starttls_auto?, client.starttls_always?]
client.enable_starttls
p [:always, client.starttls?, client.starttls_auto?, client.starttls_always?, client.started?]
other = Net::SMTP.new("mail.invalid")
other.enable_tls
p [:direct, other.tls?, other.ssl?, other.started?]
legacy = Net::SMTP.new("mail.invalid")
legacy.enable_ssl
p [:legacy, legacy.tls?, legacy.ssl?, legacy.started?]
