# targets: Net::IMAP::Config.global Net::IMAP::Config.default Net::IMAP::Config.version_defaults Net::IMAP::Config.[] Net::IMAP::Config#to_h Net::IMAP::Config#to_s Net::IMAP::Config#inspect Net::IMAP::Config#with Net::IMAP::Config#load_defaults Net::IMAP::Config#update Net::IMAP::Config#pretty_print Net::IMAP::Config#responses_without_args Net::IMAP::Config#responses_without_args=
require "net/imap"
require "pp"
c = Net::IMAP::Config.new
p [:defaults, Net::IMAP::Config[c] == c, Net::IMAP::Config.default.frozen?, Net::IMAP::Config.global.class, Net::IMAP::Config.version_defaults.key?(:current)]
c.load_defaults(:current)
c.update(open_timeout: 3)
d = c.with(open_timeout: 4)
p [:override, c.to_h[:open_timeout], d.open_timeout, c.to_s.include?("Config"), c.inspect.include?("Config")]
c.responses_without_args = :frozen_dup
p [:responses, c.responses_without_args]
out = +""
q = PP.new(out, 30)
c.pretty_print(q)
q.flush
p [:render, out.include?("Config")]
