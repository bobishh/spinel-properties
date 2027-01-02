# targets: Net::IMAP::ResponseParser::ParserUtils::Generator#def_char_matchers Net::IMAP::ResponseParser::ParserUtils::Generator#def_token_matchers
require "net/imap"
class FragmentParser < Net::IMAP::ResponseParser
  extend Net::IMAP::ResponseParser::ParserUtils::Generator
  def_char_matchers :open_list, "(", :T_LPAR
  def_token_matchers :quantity, T_NUMBER, coerce: Integer
  def response
    [peek_open_list?, open_list?, quantity?, quantity?]
  end
end

["(42)", "17", "(abc)"].each do |sample|
  p [sample, FragmentParser.new.parse(sample)]
end
