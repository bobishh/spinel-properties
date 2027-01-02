# targets: Net::SMTP::Address#address Net::SMTP::Address#parameters Net::SMTP::Address#to_s
require "net/smtp"
[Net::SMTP::Address.new("a@example.invalid"), Net::SMTP::Address.new("b@example.invalid", "NOTIFY=SUCCESS")].each do |address|
  p [:address, address.address, address.parameters, address.to_s]
end
