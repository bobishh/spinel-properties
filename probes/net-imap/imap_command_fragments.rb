# targets: Net::IMAP::Atom#send_data Net::IMAP::ClientID#send_data Net::IMAP::CommandData#send_data Net::IMAP::Flag#send_data Net::IMAP::Literal#send_data Net::IMAP::Literal8#send_data Net::IMAP::PartialRange#send_data Net::IMAP::RawData#send_data Net::IMAP::ValidNonLiteralData#send_data
require "net/imap"

class FragmentLog
  def put_string(text)
    p [:text, text]
  end

  def send_literal(text, tag, non_sync:)
    p [:literal, tag, non_sync, text.bytes]
  end

  def send_binary_literal(text, tag, non_sync:)
    p [:binary, tag, non_sync, text.bytes]
  end

  def send_data(values, tag)
    p [:fields, tag, values&.map { |v| v&.data }]
  end
end

k = Net::IMAP
log = FragmentLog.new
k::Atom.new(data: "ALL").send_data(log, "A")
k::Flag.new(data: "Seen").send_data(log, "A")
k::QuotedString.new(data: 'a"b').send_data(log, "A")
k::PartialRange.new(data: -7..-2).send_data(log, "A")
k::Literal.new(data: "é", non_sync: true).send_data(log, "B")
k::Literal8.new(data: "\0a", non_sync: false).send_data(log, "B")
k::RawData.new(data: "a {2}\r\nxy b ~{1+}\r\n\0").send_data(log, "C")
k::ClientID.new(data: {"name"=>"local", "version"=>nil}).send_data(log, "D")
begin
  k::CommandData.new(data: "unknown").send_data(log, "E")
rescue NoMethodError => e
  p [:abstract, e.class]
end
