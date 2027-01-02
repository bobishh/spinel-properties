# targets: Net::IMAP::ResponseParser#body_fld_enc Net::IMAP::ResponseParser#case_insensitive__string Net::IMAP::ResponseParser#case_insensitive__string? Net::IMAP::ResponseParser#date_time Net::IMAP::ResponseParser#lookahead_case_insensitive__string! Net::IMAP::ResponseParser#lookahead_quoted! Net::IMAP::ResponseParser#lookahead_string! Net::IMAP::ResponseParser#lookahead_string8! Net::IMAP::ResponseParser#lookahead_tagged_ext_label! Net::IMAP::ResponseParser#media_subtype Net::IMAP::ResponseParser#quoted Net::IMAP::ResponseParser#quoted? Net::IMAP::ResponseParser#search_modifier_name Net::IMAP::ResponseParser#string Net::IMAP::ResponseParser#string8 Net::IMAP::ResponseParser#string8? Net::IMAP::ResponseParser#string? Net::IMAP::ResponseParser#tagged_ext_label Net::IMAP::ResponseParser#tagged_ext_label?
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
p ["body_fld_enc", s.test("\"MiXeD\"") { |x| x.body_fld_enc }, s.test("!") { |x| x.body_fld_enc }]
p ["case_insensitive__string", s.test("\"MiXeD\"") { |x| x.case_insensitive__string }, s.test("!") { |x| x.case_insensitive__string }]
p ["case_insensitive__string?", s.test("\"MiXeD\"") { |x| x.case_insensitive__string? }, s.test("!") { |x| x.case_insensitive__string? }]
p ["date_time", s.test("\"MiXeD\"") { |x| x.date_time }, s.test("!") { |x| x.date_time }]
p ["lookahead_case_insensitive__string!", s.test("\"MiXeD\"") { |x| x.lookahead_case_insensitive__string! }, s.test("!") { |x| x.lookahead_case_insensitive__string! }]
p ["lookahead_quoted!", s.test("\"MiXeD\"") { |x| x.lookahead_quoted! }, s.test("!") { |x| x.lookahead_quoted! }]
p ["lookahead_string!", s.test("\"MiXeD\"") { |x| x.lookahead_string! }, s.test("!") { |x| x.lookahead_string! }]
p ["lookahead_string8!", s.test("\"MiXeD\"") { |x| x.lookahead_string8! }, s.test("!") { |x| x.lookahead_string8! }]
p ["lookahead_tagged_ext_label!", s.test("item") { |x| x.lookahead_tagged_ext_label! }, s.test("!") { |x| x.lookahead_tagged_ext_label! }]
p ["media_subtype", s.test("\"MiXeD\"") { |x| x.media_subtype }, s.test("!") { |x| x.media_subtype }]
p ["quoted", s.test("\"MiXeD\"") { |x| x.quoted }, s.test("!") { |x| x.quoted }]
p ["quoted?", s.test("\"MiXeD\"") { |x| x.quoted? }, s.test("!") { |x| x.quoted? }]
p ["search_modifier_name", s.test("item") { |x| x.search_modifier_name }, s.test("!") { |x| x.search_modifier_name }]
p ["string", s.test("\"MiXeD\"") { |x| x.string }, s.test("!") { |x| x.string }]
p ["string8", s.test("\"MiXeD\"") { |x| x.string8 }, s.test("!") { |x| x.string8 }]
p ["string8?", s.test("\"MiXeD\"") { |x| x.string8? }, s.test("!") { |x| x.string8? }]
p ["string?", s.test("\"MiXeD\"") { |x| x.string? }, s.test("!") { |x| x.string? }]
p ["tagged_ext_label", s.test("item") { |x| x.tagged_ext_label }, s.test("!") { |x| x.tagged_ext_label }]
p ["tagged_ext_label?", s.test("item") { |x| x.tagged_ext_label? }, s.test("!") { |x| x.tagged_ext_label? }]
