# targets: Net::IMAP::ResponseParser#PLUS! Net::IMAP::ResponseParser#PLUS? Net::IMAP::ResponseParser#SP! Net::IMAP::ResponseParser#SP? Net::IMAP::ResponseParser#STAR! Net::IMAP::ResponseParser#STAR? Net::IMAP::ResponseParser#lbra Net::IMAP::ResponseParser#lbra? Net::IMAP::ResponseParser#lookahead_PLUS? Net::IMAP::ResponseParser#lookahead_SP? Net::IMAP::ResponseParser#lookahead_STAR? Net::IMAP::ResponseParser#lookahead_body? Net::IMAP::ResponseParser#lookahead_lbra? Net::IMAP::ResponseParser#lookahead_lpar? Net::IMAP::ResponseParser#lookahead_rbra? Net::IMAP::ResponseParser#lookahead_rpar? Net::IMAP::ResponseParser#lookahead_thread_list? Net::IMAP::ResponseParser#lookahead_thread_nested? Net::IMAP::ResponseParser#lpar Net::IMAP::ResponseParser#lpar? Net::IMAP::ResponseParser#peek_PLUS? Net::IMAP::ResponseParser#peek_SP? Net::IMAP::ResponseParser#peek_STAR? Net::IMAP::ResponseParser#peek_lbra? Net::IMAP::ResponseParser#peek_lpar? Net::IMAP::ResponseParser#peek_rbra? Net::IMAP::ResponseParser#peek_rpar? Net::IMAP::ResponseParser#quirky_SP? Net::IMAP::ResponseParser#rbra Net::IMAP::ResponseParser#rbra? Net::IMAP::ResponseParser#rpar Net::IMAP::ResponseParser#rpar?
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
p ["PLUS!", s.test("+") { |x| x.PLUS! }, s.test("!") { |x| x.PLUS! }]
p ["PLUS?", s.test("+") { |x| x.PLUS? }, s.test("!") { |x| x.PLUS? }]
p ["SP!", s.test(" ") { |x| x.SP! }, s.test("!") { |x| x.SP! }]
p ["SP?", s.test(" ") { |x| x.SP? }, s.test("!") { |x| x.SP? }]
p ["STAR!", s.test("*") { |x| x.STAR! }, s.test("!") { |x| x.STAR! }]
p ["STAR?", s.test("*") { |x| x.STAR? }, s.test("!") { |x| x.STAR? }]
p ["lbra", s.test("[") { |x| x.lbra }, s.test("!") { |x| x.lbra }]
p ["lbra?", s.test("[") { |x| x.lbra? }, s.test("!") { |x| x.lbra? }]
p ["lookahead_PLUS?", s.test("+") { |x| x.lookahead_PLUS? }, s.test("!") { |x| x.lookahead_PLUS? }]
p ["lookahead_SP?", s.test(" ") { |x| x.lookahead_SP? }, s.test("!") { |x| x.lookahead_SP? }]
p ["lookahead_STAR?", s.test("*") { |x| x.lookahead_STAR? }, s.test("!") { |x| x.lookahead_STAR? }]
p ["lookahead_body?", s.test("(") { |x| x.lookahead_body? }, s.test("!") { |x| x.lookahead_body? }]
p ["lookahead_lbra?", s.test("[") { |x| x.lookahead_lbra? }, s.test("!") { |x| x.lookahead_lbra? }]
p ["lookahead_lpar?", s.test("(") { |x| x.lookahead_lpar? }, s.test("!") { |x| x.lookahead_lpar? }]
p ["lookahead_rbra?", s.test("]") { |x| x.lookahead_rbra? }, s.test("!") { |x| x.lookahead_rbra? }]
p ["lookahead_rpar?", s.test(")") { |x| x.lookahead_rpar? }, s.test("!") { |x| x.lookahead_rpar? }]
p ["lookahead_thread_list?", s.test("(") { |x| x.lookahead_thread_list? }, s.test("!") { |x| x.lookahead_thread_list? }]
p ["lookahead_thread_nested?", s.test("(") { |x| x.lookahead_thread_nested? }, s.test("!") { |x| x.lookahead_thread_nested? }]
p ["lpar", s.test("(") { |x| x.lpar }, s.test("!") { |x| x.lpar }]
p ["lpar?", s.test("(") { |x| x.lpar? }, s.test("!") { |x| x.lpar? }]
p ["peek_PLUS?", s.test("+") { |x| x.peek_PLUS? }, s.test("!") { |x| x.peek_PLUS? }]
p ["peek_SP?", s.test(" ") { |x| x.peek_SP? }, s.test("!") { |x| x.peek_SP? }]
p ["peek_STAR?", s.test("*") { |x| x.peek_STAR? }, s.test("!") { |x| x.peek_STAR? }]
p ["peek_lbra?", s.test("[") { |x| x.peek_lbra? }, s.test("!") { |x| x.peek_lbra? }]
p ["peek_lpar?", s.test("(") { |x| x.peek_lpar? }, s.test("!") { |x| x.peek_lpar? }]
p ["peek_rbra?", s.test("]") { |x| x.peek_rbra? }, s.test("!") { |x| x.peek_rbra? }]
p ["peek_rpar?", s.test(")") { |x| x.peek_rpar? }, s.test("!") { |x| x.peek_rpar? }]
p ["quirky_SP?", s.test(" ") { |x| x.quirky_SP? }, s.test("!") { |x| x.quirky_SP? }]
p ["rbra", s.test("]") { |x| x.rbra }, s.test("!") { |x| x.rbra }]
p ["rbra?", s.test("]") { |x| x.rbra? }, s.test("!") { |x| x.rbra? }]
p ["rpar", s.test(")") { |x| x.rpar }, s.test("!") { |x| x.rpar }]
p ["rpar?", s.test(")") { |x| x.rpar? }, s.test("!") { |x| x.rpar? }]
