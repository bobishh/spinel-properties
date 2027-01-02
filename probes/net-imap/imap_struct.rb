# targets: Net::IMAP::Config::Struct.[] Net::IMAP::Config::Struct.new Net::IMAP::Config::Struct.members Net::IMAP::Config::Struct.keyword_init? Net::IMAP::Config::Struct.inspect Net::IMAP::Config::Struct#debug Net::IMAP::Config::Struct#debug= Net::IMAP::Config::Struct#open_timeout Net::IMAP::Config::Struct#open_timeout= Net::IMAP::Config::Struct#idle_response_timeout Net::IMAP::Config::Struct#idle_response_timeout= Net::IMAP::Config::Struct#max_non_synchronizing_literal Net::IMAP::Config::Struct#max_non_synchronizing_literal= Net::IMAP::Config::Struct#max_response_size Net::IMAP::Config::Struct#max_response_size= Net::IMAP::Config::Struct#responses_without_block Net::IMAP::Config::Struct#responses_without_block= Net::IMAP::Config::Struct#parser_use_deprecated_uidplus_data Net::IMAP::Config::Struct#parser_use_deprecated_uidplus_data= Net::IMAP::Config::Struct#parser_max_deprecated_uidplus_data_size Net::IMAP::Config::Struct#parser_max_deprecated_uidplus_data_size=
require "net/imap"
k = Net::IMAP::Config::Struct
s = k.new
p [:class, k.inspect, k.keyword_init?, k.members.length, s == k[]]
s.debug = false
s.open_timeout = 1
s.idle_response_timeout = 3
s.max_non_synchronizing_literal = 1024
s.max_response_size = 8192
s.responses_without_block = :frozen_dup
s.parser_use_deprecated_uidplus_data = false
s.parser_max_deprecated_uidplus_data_size = 0
p [:fields, s.debug, s.open_timeout, s.idle_response_timeout, s.max_non_synchronizing_literal, s.max_response_size, s.responses_without_block, s.parser_use_deprecated_uidplus_data, s.parser_max_deprecated_uidplus_data_size]
