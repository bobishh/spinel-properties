# targets: Net::IMAP::ResponseParser::Token#symbol Net::IMAP::ResponseParser::Token#symbol= Net::IMAP::ResponseParser::Token#value Net::IMAP::ResponseParser::Token#value= Net::IMAP::ResponseParser::Token.[] Net::IMAP::ResponseParser::Token.inspect Net::IMAP::ResponseParser::Token.keyword_init? Net::IMAP::ResponseParser::Token.members Net::IMAP::ResponseParser::Token.new
require "net/imap"
k = Net::IMAP::ResponseParser::Token
t = k.new(:NUMBER, "42")
p [:type, k.inspect, k.keyword_init?, k.members, k[:NUMBER,"42"] == t]
t.symbol = :ATOM
t.value = "abc"
p [:token, t.symbol, t.value]
