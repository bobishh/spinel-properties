# targets: Net::POP3#active? Net::POP3#address Net::POP3#inspect Net::POP3#open_timeout Net::POP3#open_timeout= Net::POP3#port Net::POP3#read_timeout Net::POP3#read_timeout= Net::POP3#set_debug_output Net::POP3#started? Net::POP3.default_pop3_port Net::POP3.default_pop3s_port Net::POP3.default_port Net::POP3.socket_type
require "net/pop"
require "stringio"
c = Net::POP3.new("mail.invalid", 1110)
p [:defaults, Net::POP3.default_pop3_port, Net::POP3.default_pop3s_port, Net::POP3.default_port, Net::POP3.socket_type]
p [:offline, c.address, c.port, c.started?, c.active?, c.inspect]
c.open_timeout = 1
c.read_timeout = 2
out = StringIO.new
c.set_debug_output(out)
p [:custom, c.open_timeout, c.read_timeout, out.string]
