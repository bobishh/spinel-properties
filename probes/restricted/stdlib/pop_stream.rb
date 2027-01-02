# targets: Net::APOP#apop? Net::POP3#auth_only Net::POP3#disable_ssl Net::POP3#enable_ssl Net::POP3#use_ssl? Net::POP3.APOP Net::POP3.auth_only Net::POP3.certs Net::POP3.create_ssl_params Net::POP3.disable_ssl Net::POP3.enable_ssl Net::POP3.ssl_params Net::POP3.use_ssl? Net::POP3.verify Net::POP3Command#apop Net::POP3Command#auth
require "net/pop"
require "stringio"

class MemoryPOP < Net::POP3
  private

  def do_start(account, password)
    @socket = StringIO.new
    @started = true
    p [:opened, account, password.size]
  end
end

class Mailbox < StringIO
  def write_nonblock(data, exception: true)
    p [:sent, data.chomp]
    data.bytesize
  end
end

pop = Net::POP3
p [pop.APOP(true), pop.APOP(false), Net::APOP.new("mail.invalid").apop?]
pop.enable_ssl(verify_mode: 1, ca_file: "sample.pem")
p [pop.use_ssl?, pop.ssl_params, pop.certs, pop.verify, pop.create_ssl_params(1)]
pop.disable_ssl
p pop.use_ssl?
client = MemoryPOP.new("mail.invalid")
client.enable_ssl(verify_mode: 1)
p client.use_ssl?
client.disable_ssl
p [client.use_ssl?, client.auth_only("sample", "demo"), client.started?]
p MemoryPOP.auth_only("mail.invalid", 110, "example", "fixture")
stream = Mailbox.new("+OK Ready\r\n+OK User\r\n+OK Accepted\r\n")
cmd = Net::POP3Command.new(Net::InternetMessageIO.new(stream))
p cmd.auth("sample", "demo")
begin
  cmd.apop("sample", "demo")
rescue Net::POPAuthenticationError => e
  p e.class
end
