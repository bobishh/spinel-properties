# targets: Net::SMTPError#message Net::SMTPError#response
require "net/smtp"
r=Net::SMTP::Response.parse("550 no such item\n")
e=Net::SMTPFatalError.new(r)
p [e.message,e.response.status]
