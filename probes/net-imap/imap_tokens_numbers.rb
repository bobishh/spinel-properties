# targets: Net::IMAP::ResponseParser#body_fld_lines Net::IMAP::ResponseParser#body_fld_octets Net::IMAP::ResponseParser#lookahead_number! Net::IMAP::ResponseParser#mod_sequence_value Net::IMAP::ResponseParser#mod_sequence_valzer Net::IMAP::ResponseParser#number Net::IMAP::ResponseParser#number64 Net::IMAP::ResponseParser#number64? Net::IMAP::ResponseParser#number? Net::IMAP::ResponseParser#nz_number Net::IMAP::ResponseParser#nz_number64 Net::IMAP::ResponseParser#nz_number? Net::IMAP::ResponseParser#permsg_modsequence Net::IMAP::ResponseParser#uniqueid Net::IMAP::ResponseParser#x_gm_id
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
p ["body_fld_lines", s.test("42") { |x| x.body_fld_lines }, s.test("!") { |x| x.body_fld_lines }]
p ["body_fld_octets", s.test("42") { |x| x.body_fld_octets }, s.test("!") { |x| x.body_fld_octets }]
p ["lookahead_number!", s.test("42") { |x| x.lookahead_number! }, s.test("!") { |x| x.lookahead_number! }]
p ["mod_sequence_value", s.test("42") { |x| x.mod_sequence_value }, s.test("!") { |x| x.mod_sequence_value }]
p ["mod_sequence_valzer", s.test("42") { |x| x.mod_sequence_valzer }, s.test("!") { |x| x.mod_sequence_valzer }]
p ["number", s.test("42") { |x| x.number }, s.test("!") { |x| x.number }]
p ["number64", s.test("42") { |x| x.number64 }, s.test("!") { |x| x.number64 }]
p ["number64?", s.test("42") { |x| x.number64? }, s.test("!") { |x| x.number64? }]
p ["number?", s.test("42") { |x| x.number? }, s.test("!") { |x| x.number? }]
p ["nz_number", s.test("42") { |x| x.nz_number }, s.test("!") { |x| x.nz_number }]
p ["nz_number64", s.test("42") { |x| x.nz_number64 }, s.test("!") { |x| x.nz_number64 }]
p ["nz_number?", s.test("42") { |x| x.nz_number? }, s.test("!") { |x| x.nz_number? }]
p ["permsg_modsequence", s.test("42") { |x| x.permsg_modsequence }, s.test("!") { |x| x.permsg_modsequence }]
p ["uniqueid", s.test("42") { |x| x.uniqueid }, s.test("!") { |x| x.uniqueid }]
p ["x_gm_id", s.test("42") { |x| x.x_gm_id }, s.test("!") { |x| x.x_gm_id }]
