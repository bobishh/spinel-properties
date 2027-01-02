# targets: Net::SMTP#data Net::SMTP#ehlo Net::SMTP#finish Net::SMTP#get_response Net::SMTP#helo Net::SMTP#mailfrom Net::SMTP#open_message_stream Net::SMTP#quit Net::SMTP#rcptto Net::SMTP#rcptto_list Net::SMTP#ready Net::SMTP#rset Net::SMTP#send_mail Net::SMTP#send_message Net::SMTP#sendmail Net::SMTP#start Net::SMTP.start
require "net/smtp"
require "stringio"

class ReplyStream < StringIO
  attr_reader :sent

  def initialize(text)
    super(text)
    @sent = +""
  end

  def write_nonblock(data, exception: true)
    @sent << data
    data.bytesize
  end
end

class MemorySMTP < Net::SMTP
  attr_reader :stream

  private

  def tcp_socket(host, port)
    @stream = ReplyStream.new(host)
  end
end

hello = "220 Ready\r\n250-local\r\n250 SIZE 4096\r\n"
ok = "250 OK\r\n"
bye = "221 Bye\r\n"
message = ok * 2 + "354 Send data\r\n" + ok
source = "a@example.invalid"
dest = "b@example.invalid"
client = MemorySMTP.new(hello + ok * 8 + message * 5 + bye, starttls: false)
client.open_timeout = nil
client.start
p [:started, client.started?, client.capabilities]
p [:greeting, client.helo("local").status, client.ehlo("local").status, client.get_response("NOOP").status]
p [:envelope, client.mailfrom(source).status, client.rcptto(dest).status,
   client.rcptto_list([dest, source]) { :accepted }, client.rset.status]
begin
  client.rcptto_list([])
rescue ArgumentError => e
  p [:empty, e.class]
end
p [:from, client.mailfrom(source).status, client.rcptto(dest).status, client.data("first\n.second").status]
p [:body, client.send_message("one", source, dest).status,
   client.send_mail("two", source, dest).status, client.sendmail("three", source, [dest]).status]
p [:stream, client.open_message_stream(source, dest) { |out| out << "a\n" << "b" }.status]
client.finish
p [:finished, client.started?, client.stream.closed?, client.stream.sent.lines.map(&:chomp)]
MemorySMTP.start(hello + message + bye, starttls: false) do |c|
  p [:ready, c.ready(source, dest) { |out| out.puts("mail") }.status, c.stream.sent.lines.map(&:chomp)]
end
last = MemorySMTP.new(hello + bye, starttls: false)
last.open_timeout = nil
last.start
p [:quit, last.quit.status, last.stream.sent.lines.map(&:chomp)]
last.stream.close
last.finish
