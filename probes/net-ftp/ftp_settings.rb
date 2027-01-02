# targets: Net::FTP.default_passive Net::FTP.default_passive= Net::FTP#binary Net::FTP#binary= Net::FTP#close Net::FTP#closed? Net::FTP#debug_mode Net::FTP#debug_mode= Net::FTP#debug_output Net::FTP#debug_output= Net::FTP#debug_print Net::FTP#last_response Net::FTP#last_response_code Net::FTP#lastresp Net::FTP#open_timeout Net::FTP#open_timeout= Net::FTP#passive Net::FTP#passive= Net::FTP#read_timeout Net::FTP#read_timeout= Net::FTP#resume Net::FTP#resume= Net::FTP#return_code Net::FTP#return_code= Net::FTP#use_pasv_ip Net::FTP#use_pasv_ip= Net::FTP#welcome
require "net/ftp"
require "stringio"
Net::FTP.default_passive = false
c = Net::FTP.new
p [:initial, Net::FTP.default_passive, c.closed?, c.binary, c.passive, c.welcome, c.lastresp, c.last_response, c.last_response_code]
c.binary = false
c.passive = true
c.resume = true
c.use_pasv_ip = false
c.open_timeout = 1
c.read_timeout = 2
c.return_code = "x"
p [:settings, c.binary, c.passive, c.resume, c.use_pasv_ip, c.open_timeout, c.read_timeout, c.return_code]
log = StringIO.new
c.debug_output = log
c.debug_mode = true
c.debug_print("local")
p [:log, c.debug_mode, c.debug_output == log, log.string]
p [:closed, c.close, c.closed?]
