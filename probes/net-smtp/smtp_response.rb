# targets: Net::SMTP::Response#capabilities Net::SMTP::Response#continue? Net::SMTP::Response#exception_class Net::SMTP::Response#message Net::SMTP::Response#status Net::SMTP::Response#status_type_char Net::SMTP::Response#string Net::SMTP::Response#success? Net::SMTP::Response.parse
require "net/smtp"
["250-mail.invalid\r\n250-SIZE 100\r\n250 HELP\r\n", "354 Continue\r\n", "450 Busy\r\n", "550 Missing\r\n"].each do |text|
  response = Net::SMTP::Response.parse(text)
  p [:status, response.status, response.status_type_char, response.success?, response.continue?, response.exception_class]
  p [:details, response.message, response.string, response.capabilities]
end
