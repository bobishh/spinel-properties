# targets: Net::IMAP::ResponseParser#parse Net::IMAP::ResponseParser#config Net::IMAP::ResponseParser::Patterns.unescape_quoted Net::IMAP::ResponseParser::Patterns.unescape_quoted!
require "net/imap"
parser = Net::IMAP::ResponseParser.new
p [:config, parser.config.class]
["* 2 EXISTS\r\n", "A1 OK done\r\n", "* BAD error\r\n", "?\r\n"].each do |text|
  begin
    response = parser.parse(text)
    p [:response, response.class, response.name, response.data.to_s]
  rescue Net::IMAP::ResponseParseError => e
    p [:bad, e.class]
  end
end
s = +'a\"b'
p [:quote, Net::IMAP::ResponseParser::Patterns.unescape_quoted(s), Net::IMAP::ResponseParser::Patterns.unescape_quoted!(s), s]
