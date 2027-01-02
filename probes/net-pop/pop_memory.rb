# targets: Net::POP3#apop? Net::POP3#delete_all Net::POP3#each Net::POP3#each_mail Net::POP3#finish Net::POP3#logging Net::POP3#mails Net::POP3#n_bytes Net::POP3#n_mails Net::POP3#reset Net::POP3#set_all_uids Net::POP3#start Net::POP3.delete_all Net::POP3.foreach Net::POP3.start Net::POP3Command#dele Net::POP3Command#inspect Net::POP3Command#list Net::POP3Command#quit Net::POP3Command#retr Net::POP3Command#rset Net::POP3Command#socket Net::POP3Command#stat Net::POP3Command#top Net::POP3Command#uidl Net::POPMail#all Net::POPMail#delete Net::POPMail#delete! Net::POPMail#header Net::POPMail#mail Net::POPMail#pop Net::POPMail#top
require "net/pop"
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

INDEX = "+OK Ready\r\n+OK 2 33\r\n+OK List\r\n1 11\r\n2 22\r\n.\r\n"
UIDS = "+OK UIDs\r\n1 a1\r\n2 a2\r\n.\r\n"
MESSAGE = "+OK Message\r\nSubject: example\r\n\r\n..text\r\n.\r\n"
HEADER = "+OK Header\r\nSubject: example\r\n\r\n.\r\n"
OK = "+OK\r\n"

stream = ReplyStream.new(INDEX + UIDS + HEADER + MESSAGE + OK * 3)
io = Net::InternetMessageIO.new(stream)
cmd = Net::POP3Command.new(io)
p [:command, cmd.socket.equal?(io), cmd.inspect.include?("POP3Command"), cmd.stat, cmd.list, cmd.uidl]
cmd.top(1) { |line| p [:header, line] }
cmd.retr(2) { |line| p [:line, line] }
p [:changes, cmd.dele(2), cmd.rset, cmd.quit, stream.sent.lines.map(&:chomp)]
begin
  bad = Net::InternetMessageIO.new(ReplyStream.new(OK + "+OK Missing counts\r\n"))
  Net::POP3Command.new(bad).stat
rescue Net::POPBadResponse => e
  p [:bad_count, e.class]
end

class MemoryPOP < Net::POP3
  attr_reader :input

  private

  def do_start(*)
    @input = ReplyStream.new(@address)
    @socket = Net::InternetMessageIO.new(@input)
    @command = Net::POP3Command.new(@socket)
    @started = true
  end
end

client = MemoryPOP.new(INDEX + UIDS + HEADER + MESSAGE * 4 + OK * 6)
log = +""
client.set_debug_output(log)
client.logging("local")
p [:before, log, client.apop?, client.started?]
client.start(nil, nil)
p [:size, client.started?, client.n_mails, client.n_bytes]
first, second = client.mails
client.set_all_uids
client.each { |m| p [:item, m.number, m.uidl] }
client.each_mail { |m| p [:length, m.number, m.length] }
p [:message, first.header, first.top(1), first.all, first.mail]
first.pop { |line| p [:chunk, line] }
first.delete
second.delete!
p [:deleted, first.deleted?, second.deleted?]
client.reset
p [:reset, first.deleted?, second.deleted?]
client.delete_all
p [:all, client.mails.map(&:deleted?)]
client.finish
p [:closed, client.started?, client.input.closed?, client.input.sent.lines.map(&:chomp)]
MemoryPOP.start(OK * 2) { |c| p [:block, c.started?] }
MemoryPOP.foreach(INDEX + OK) { |m| p [:each, m.number] }
MemoryPOP.delete_all(INDEX + OK * 3) { |m| p [:before_delete, m.number, m.deleted?] }
