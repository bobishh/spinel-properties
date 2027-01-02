# targets: Net::SMTP#address Net::SMTP#capabilities Net::SMTP#capable? Net::SMTP#debug_output= Net::SMTP#esmtp Net::SMTP#esmtp= Net::SMTP#esmtp? Net::SMTP#inspect Net::SMTP#open_timeout Net::SMTP#open_timeout= Net::SMTP#port Net::SMTP#read_timeout Net::SMTP#read_timeout= Net::SMTP#set_debug_output Net::SMTP#started? Net::SMTP.default_port Net::SMTP.default_submission_port Net::SMTP.default_ssl_port Net::SMTP.default_tls_port
require "net/smtp"
require "stringio"
s = Net::SMTP.new("mail.invalid", 2525)
p [:defaults, Net::SMTP.default_port, Net::SMTP.default_submission_port, Net::SMTP.default_ssl_port, Net::SMTP.default_tls_port]
p [:offline, s.address, s.port, s.inspect, s.started?, s.esmtp, s.capabilities, s.capable?("SIZE")]
s.esmtp = false
s.open_timeout = 0.5
s.read_timeout = 1
out = StringIO.new
s.set_debug_output(out)
s.debug_output = nil
p [:custom, s.esmtp?, s.open_timeout, s.read_timeout, out.string]
