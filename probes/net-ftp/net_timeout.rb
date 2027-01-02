# targets: Timeout.timeout Timeout::ExitException#exception
require "net/ftp"
p [:zero, Timeout.timeout(0) { |limit| [limit, :done] }]
p [:disabled, Timeout.timeout(nil) { :now }]
e = Timeout::ExitException.new("local")
p [:error, e.exception.equal?(e), e.exception("other").message]
