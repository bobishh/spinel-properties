# targets: Net::IMAP::CommandData#data Net::IMAP::CommandData#validate Net::IMAP::CommandData.[] Net::IMAP::CommandData.inspect Net::IMAP::CommandData.members Net::IMAP::CommandData.new Net::IMAP::CommandData.validate Net::IMAP::Literal#bytesize Net::IMAP::Literal#validate Net::IMAP::Literal.validate Net::IMAP::Literal8#validate Net::IMAP::RawData#validate Net::IMAP::RawData.split Net::IMAP::Atom#validate Net::IMAP::ClientID#validate Net::IMAP::ValidNonLiteralData#ascii_only? Net::IMAP::ValidNonLiteralData#validate
require "net/imap"
k = Net::IMAP
p [:command, k::CommandData.inspect, k::CommandData.members]
c = k::CommandData.new(data: "abc")
p [:data, c.data, c.validate, c == k::CommandData[data: "abc"], k::CommandData.validate(data: "abc").class]
literal = k::Literal.new(data: "é")
p [:literal, literal.bytesize, literal.validate, k::Literal.validate(data: "ok").class, k::Literal8.new(data: "abc").validate]
p [:raw, k::RawData.new(data: "abc").validate, k::RawData.split("a b").class]
p [:atom, k::Atom.new(data: "item").validate, k::ClientID.new(data: {"name"=>"local"}).validate]
x = k::ValidNonLiteralData.new(data: "text")
p [:text, x.ascii_only?, x.validate]
