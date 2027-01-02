# targets: Net::IMAP::ResponseParser#CRLF! Net::IMAP::ResponseParser#CRLF? Net::IMAP::ResponseParser#EOF! Net::IMAP::ResponseParser#EOF? Net::IMAP::ResponseParser#NIL! Net::IMAP::ResponseParser#NIL? Net::IMAP::ResponseParser#lookahead_CRLF! Net::IMAP::ResponseParser#lookahead_EOF! Net::IMAP::ResponseParser#lookahead_NIL!
require "net/imap"
class SingleToken < Net::IMAP::ResponseParser
  def test(text, &block)
    @probe = block
    parse(text)
  rescue Net::IMAP::ResponseParseError => e
    e.class
  end
  def response
    @probe.call(self)
  end
end
s = SingleToken.new
p ["CRLF!", s.test("\r\n") { |x| x.CRLF! }, s.test("!") { |x| x.CRLF! }]
p ["CRLF?", s.test("\r\n") { |x| x.CRLF? }, s.test("!") { |x| x.CRLF? }]
p ["EOF!", s.test("") { |x| x.EOF! }, s.test("!") { |x| x.EOF! }]
p ["EOF?", s.test("") { |x| x.EOF? }, s.test("!") { |x| x.EOF? }]
p ["NIL!", s.test("NIL") { |x| x.NIL! }, s.test("!") { |x| x.NIL! }]
p ["NIL?", s.test("NIL") { |x| x.NIL? }, s.test("!") { |x| x.NIL? }]
p ["lookahead_CRLF!", s.test("\r\n") { |x| x.lookahead_CRLF! }, s.test("!") { |x| x.lookahead_CRLF! }]
p ["lookahead_EOF!", s.test("") { |x| x.lookahead_EOF! }, s.test("!") { |x| x.lookahead_EOF! }]
p ["lookahead_NIL!", s.test("NIL") { |x| x.lookahead_NIL! }, s.test("!") { |x| x.lookahead_NIL! }]
