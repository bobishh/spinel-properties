# targets: Net::IMAP::Config#sasl_ir? Net::IMAP::Config::AttrAccessors#enforce_logindisabled Net::IMAP::Config::AttrAccessors#enforce_logindisabled= Net::IMAP::Config::AttrAccessors#sasl_ir Net::IMAP::Config::AttrAccessors#sasl_ir= Net::IMAP::Config::AttrInheritance#enforce_logindisabled Net::IMAP::Config::AttrInheritance#sasl_ir Net::IMAP::Config::AttrTypeCoercion#enforce_logindisabled= Net::IMAP::Config::AttrTypeCoercion#sasl_ir= Net::IMAP::Config::Struct#enforce_logindisabled Net::IMAP::Config::Struct#enforce_logindisabled= Net::IMAP::Config::Struct#sasl_ir Net::IMAP::Config::Struct#sasl_ir=
require "net/imap"

class LocalOptions
  include Net::IMAP::Config::AttrAccessors
end

config = Net::IMAP::Config.new
p [:inherited, config.sasl_ir, config.sasl_ir?, config.enforce_logindisabled, config.inherited?(:sasl_ir, :enforce_logindisabled)]
record = Net::IMAP::Config::Struct.new
record.sasl_ir = config.sasl_ir
record.enforce_logindisabled = config.enforce_logindisabled
p [:record, record.sasl_ir, record.enforce_logindisabled]
options = LocalOptions.new
options.sasl_ir = record.sasl_ir
options.enforce_logindisabled = record.enforce_logindisabled
p [:copy, options.sasl_ir, options.enforce_logindisabled]
child = config.new
child.sasl_ir = options.sasl_ir
child.enforce_logindisabled = options.enforce_logindisabled
p [:local, child.sasl_ir?, child.enforce_logindisabled, child.inherited?(:sasl_ir, :enforce_logindisabled)]
child.reset
p [:reset, child.sasl_ir?, child.enforce_logindisabled, child.inherited?(:sasl_ir, :enforce_logindisabled)]
