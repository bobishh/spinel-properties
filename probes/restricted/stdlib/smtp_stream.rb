# targets: Net::InternetMessageIO#write_message_0 Net::Protocol.protocol_param Net::SMTP#auth_capable? Net::SMTP#authenticate Net::SMTP#capable_auth_types Net::SMTP#capable_cram_md5_auth? Net::SMTP#capable_login_auth? Net::SMTP#capable_plain_auth? Net::SMTP#disable_ssl Net::SMTP#disable_starttls Net::SMTP#disable_tls Net::SMTP#starttls Net::SMTP.default_ssl_context Net::SMTP::AuthCramMD5#auth Net::SMTP::AuthCramMD5#cram_md5_response Net::SMTP::AuthCramMD5#cram_secret Net::SMTP::AuthCramMD5#digest_class Net::SMTP::AuthLogin#auth Net::SMTP::AuthPlain#auth Net::SMTP::AuthXoauth2#auth Net::SMTP::Authenticator#base64_encode Net::SMTP::Authenticator#continue Net::SMTP::Authenticator#finish Net::SMTP::Authenticator#smtp Net::SMTP::Authenticator.auth_class Net::SMTP::Authenticator.auth_classes Net::SMTP::Authenticator.auth_type Net::SMTP::Authenticator.check_args Net::SMTP::Response#cram_md5_challenge
require "net/smtp"
require "stringio"

class MessageStream < StringIO
  attr_reader :data
  def initialize(*lines)
    super(lines.join("\r\n") + "\r\n")
    @data = +""
  end

  def write_nonblock(data, exception: true)
    @data << data
    data.bytesize
  end
end

class SampleProtocol < Net::Protocol
  protocol_param :sample_size, 24
end
p SampleProtocol.new.sample_size
stream = MessageStream.new("220 Ready", "235 OK", "334 VXNlcg==", "334 RGF0YQ==",
                           "235 OK", "334 YWJj", "235 OK", "235 OK")
io = Net::InternetMessageIO.new(stream)
smtp = Net::SMTP.new("mail.invalid")
smtp.instance_variable_set(:@capabilities, {"AUTH" => ["PLAIN", "LOGIN", "CRAM-MD5"]})
smtp.instance_variable_set(:@socket, io)
p [smtp.capable_auth_types, smtp.capable_login_auth?, smtp.capable_plain_auth?,
   smtp.capable_cram_md5_auth?, smtp.instance_exec { auth_capable?("UNKNOWN") }]
p Net::SMTP.default_ssl_context.class
smtp.disable_ssl
smtp.disable_tls
smtp.disable_starttls
p [smtp.ssl?, smtp.tls?, smtp.starttls?, smtp.starttls.status]
p Net::SMTP::Response.parse("334 YWJj").cram_md5_challenge
class ExampleAuth < Net::SMTP::AuthPlain
  auth_type :example
end
registry = Net::SMTP::Authenticator
p [registry.auth_classes.key?(:EXAMPLE), registry.auth_class(:example)]
[:plain, :login, :cram_md5, :xoauth2].each do |type|
  p [type, smtp.authenticate("sample", "demo", type).status]
end
p [io.write_message(".heading\nbody"), stream.data.lines.map(&:chomp)]
class ReplyList
  def initialize(*codes)
    @codes = codes
  end
  def get_response(command)
    line = @codes.shift == 334 ? "334 YWJj" : "235 OK"
    Net::SMTP::Response.parse(line)
  end
end
registry.check_args("sample", "demo")
plain = Net::SMTP::AuthPlain.new(ReplyList.new(235))
login = Net::SMTP::AuthLogin.new(ReplyList.new(334, 334, 235))
oauth = Net::SMTP::AuthXoauth2.new(ReplyList.new(235))
cram = Net::SMTP::AuthCramMD5.new(ReplyList.new(334, 235))
p [plain.auth("sample", "demo").status, login.auth("sample", "demo").status,
   oauth.auth("sample", "demo").status, cram.auth("sample", "demo").status]
p [cram.digest_class.name, cram.cram_secret("demo", 0x36).size, cram.cram_md5_response("demo", "abc").size]
auth = registry.new(ReplyList.new(334, 235))
p [auth.smtp.class, auth.base64_encode("abc"), auth.continue("sample"), auth.finish("demo").status]
io.instance_exec do
  writing { using_each_crlf_line { p write_message_0("sample\r\n") } }
end
