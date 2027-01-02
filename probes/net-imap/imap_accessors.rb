# targets: Net::IMAP::Config::AttrAccessors.attr_accessor Net::IMAP::Config::AttrAccessors#debug Net::IMAP::Config::AttrAccessors#debug= Net::IMAP::Config::AttrAccessors#open_timeout Net::IMAP::Config::AttrAccessors#open_timeout= Net::IMAP::Config::AttrAccessors#idle_response_timeout Net::IMAP::Config::AttrAccessors#idle_response_timeout= Net::IMAP::Config::AttrAccessors#max_non_synchronizing_literal Net::IMAP::Config::AttrAccessors#max_non_synchronizing_literal= Net::IMAP::Config::AttrAccessors#max_response_size Net::IMAP::Config::AttrAccessors#max_response_size= Net::IMAP::Config::AttrAccessors#responses_without_block Net::IMAP::Config::AttrAccessors#responses_without_block= Net::IMAP::Config::AttrAccessors#parser_use_deprecated_uidplus_data Net::IMAP::Config::AttrAccessors#parser_use_deprecated_uidplus_data= Net::IMAP::Config::AttrAccessors#parser_max_deprecated_uidplus_data_size Net::IMAP::Config::AttrAccessors#parser_max_deprecated_uidplus_data_size=
require "net/imap"
class LocalOptions
  include Net::IMAP::Config::AttrAccessors
end
s = LocalOptions.new
p [:default, s.open_timeout, s.debug]
s.debug = false
s.open_timeout = 2
s.idle_response_timeout = 1
s.max_non_synchronizing_literal = 512
s.max_response_size = 1024
s.responses_without_block = :frozen_dup
s.parser_use_deprecated_uidplus_data = false
s.parser_max_deprecated_uidplus_data_size = 0
p [:assigned, s.debug, s.open_timeout, s.idle_response_timeout, s.max_non_synchronizing_literal, s.max_response_size, s.responses_without_block, s.parser_use_deprecated_uidplus_data, s.parser_max_deprecated_uidplus_data_size]
begin
  Net::IMAP::Config::AttrAccessors.attr_accessor(:debug)
rescue ArgumentError => e
  p [:duplicate, e.class]
end
