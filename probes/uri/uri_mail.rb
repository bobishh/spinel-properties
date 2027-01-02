# targets: URI::MailTo#headers URI::MailTo#headers= URI::MailTo#to URI::MailTo#to= URI::MailTo#to_mailtext URI::MailTo#to_rfc822text URI::MailTo#to_s URI::MailTo.build
require "uri"
m = URI::MailTo.build(to: "a@example.invalid", headers: [["subject","hello"]])
p [:initial, m.to, m.headers, m.to_s]
m.to = "b@example.invalid"
m.headers = "subject=updated&body=test"
p [:change, m.to_mailtext, m.to_rfc822text]
