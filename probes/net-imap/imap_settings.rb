# targets: Net::IMAP::Config::AttrAccessors.attributes Net::IMAP::Config::AttrAccessors.struct Net::IMAP::Config::AttrAccessors#freeze Net::IMAP::Config::AttrVersionDefaults.version_defaults Net::IMAP::Config::AttrTypeCoercion#debug? Net::IMAP::Config::AttrInheritance#new Net::IMAP::Config::AttrInheritance#parent Net::IMAP::Config::AttrInheritance#inherited? Net::IMAP::Config::AttrInheritance#overrides? Net::IMAP::Config::AttrInheritance#inherits_defaults? Net::IMAP::Config::AttrInheritance#reset Net::IMAP::Config::AttrInheritance#debug Net::IMAP::Config::AttrInheritance#open_timeout Net::IMAP::Config::AttrInheritance#idle_response_timeout Net::IMAP::Config::AttrInheritance#max_non_synchronizing_literal Net::IMAP::Config::AttrInheritance#max_response_size Net::IMAP::Config::AttrInheritance#responses_without_block Net::IMAP::Config::AttrInheritance#parser_use_deprecated_uidplus_data Net::IMAP::Config::AttrInheritance#parser_max_deprecated_uidplus_data_size Net::IMAP::Config::AttrTypeCoercion#debug= Net::IMAP::Config::AttrTypeCoercion#open_timeout= Net::IMAP::Config::AttrTypeCoercion#idle_response_timeout= Net::IMAP::Config::AttrTypeCoercion#max_non_synchronizing_literal= Net::IMAP::Config::AttrTypeCoercion#max_response_size= Net::IMAP::Config::AttrTypeCoercion#responses_without_block= Net::IMAP::Config::AttrTypeCoercion#parser_use_deprecated_uidplus_data= Net::IMAP::Config::AttrTypeCoercion#parser_max_deprecated_uidplus_data_size=
require "net/imap"
p [:shape, Net::IMAP::Config::AttrAccessors.attributes.include?(:debug), Net::IMAP::Config::AttrAccessors.struct.class, Net::IMAP::Config::AttrVersionDefaults.version_defaults.class]
c = Net::IMAP::Config.new
s = c.new
p [:parent, s.parent.equal?(c), s.inherited?(:open_timeout), s.inherits_defaults?(:open_timeout)]
s.debug = false
s.open_timeout = 1
s.idle_response_timeout = 3
s.max_non_synchronizing_literal = 1024
s.max_response_size = 8192
s.responses_without_block = :frozen_dup
s.parser_use_deprecated_uidplus_data = false
s.parser_max_deprecated_uidplus_data_size = 0
p [:fields, s.debug, s.open_timeout, s.idle_response_timeout, s.max_non_synchronizing_literal, s.max_response_size, s.responses_without_block, s.parser_use_deprecated_uidplus_data, s.parser_max_deprecated_uidplus_data_size]
p [:override, s.overrides?(:open_timeout), s.debug?]
s.reset(:open_timeout)
p [:reset, s.inherited?(:open_timeout), s.open_timeout == c.open_timeout, s.freeze.frozen?]
