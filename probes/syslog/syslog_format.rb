# targets: Syslog.ident Syslog.opened? Syslog.options Syslog.facility Syslog.instance Syslog.inspect Syslog::Macros#LOG_MASK Syslog::Macros#LOG_UPTO Syslog::Macros.included Syslog::Constants.included
require "syslog"
p [Syslog.opened?,Syslog.ident,Syslog.options,Syslog.facility,Syslog.instance.equal?(Syslog),Syslog.inspect]
m=Module.new
Syslog::Macros.included(m)
Syslog::Constants.included(m)
o=Object.new.extend(Syslog::Macros)
p [o.LOG_MASK(0),o.LOG_MASK(3),o.LOG_UPTO(3)]
