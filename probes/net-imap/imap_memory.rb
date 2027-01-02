# targets: Net::IMAP#add_response_handler Net::IMAP#append Net::IMAP#capabilities Net::IMAP#capabilities_cached? Net::IMAP#capability Net::IMAP#capability? Net::IMAP#capable? Net::IMAP#check Net::IMAP#clear_cached_capabilities Net::IMAP#clear_responses Net::IMAP#close Net::IMAP#config Net::IMAP#connection_state Net::IMAP#copy Net::IMAP#create Net::IMAP#delete Net::IMAP#disconnect Net::IMAP#disconnected? Net::IMAP#enable Net::IMAP#examine Net::IMAP#expunge Net::IMAP#extract_responses Net::IMAP#fetch Net::IMAP#getacl Net::IMAP#getquota Net::IMAP#getquotaroot Net::IMAP#greeting Net::IMAP#host Net::IMAP#id Net::IMAP#idle Net::IMAP#idle_done Net::IMAP#idle_response_timeout Net::IMAP#inspect Net::IMAP#list Net::IMAP#logout Net::IMAP#logout! Net::IMAP#lsub Net::IMAP#max_response_size Net::IMAP#max_response_size= Net::IMAP#move Net::IMAP#namespace Net::IMAP#noop Net::IMAP#open_timeout Net::IMAP#port Net::IMAP#remove_response_handler Net::IMAP#rename Net::IMAP#response_handlers Net::IMAP#responses Net::IMAP#search Net::IMAP#select Net::IMAP#setacl Net::IMAP#setquota Net::IMAP#sort Net::IMAP#status Net::IMAP#store Net::IMAP#subscribe Net::IMAP#thread Net::IMAP#uid_copy Net::IMAP#uid_expunge Net::IMAP#uid_fetch Net::IMAP#uid_move Net::IMAP#uid_search Net::IMAP#uid_sort Net::IMAP#uid_store Net::IMAP#uid_thread Net::IMAP#unselect Net::IMAP#unsubscribe Net::IMAP#xlist
require "net/imap"
require "stringio"

class ReplayStream < StringIO
  def to_io
    self
  end

  def shutdown
    close_write
  end
end

class MemoryIMAP < Net::IMAP
  REPLIES = {
    "CAPABILITY" => "CAPABILITY IMAP4rev1 LITERAL+ IDLE",
    "ENABLE" => "ENABLED CONDSTORE",
    "ID" => 'ID ("name" "sample")',
    "NOOP" => "3 EXISTS",
    "LIST" => 'LIST () "/" Inbox',
    "LSUB" => 'LSUB () "/" Inbox',
    "XLIST" => 'XLIST () "/" Inbox',
    "NAMESPACE" => 'NAMESPACE (("" "/")) NIL NIL',
    "STATUS" => "STATUS Inbox (MESSAGES 3 UNSEEN 1)",
    "GETQUOTAROOT" => "QUOTAROOT Inbox root",
    "GETQUOTA" => "QUOTA root (STORAGE 25 200)",
    "GETACL" => "ACL Inbox reader lr",
    "SEARCH" => "SEARCH 2 3",
    "UID SEARCH" => "SEARCH 12 13",
    "SORT" => "SORT 3 2",
    "UID SORT" => "SORT 13 12",
    "THREAD" => "THREAD (2 3)",
    "UID THREAD" => "THREAD (12 13)",
    "FETCH" => "2 FETCH (UID 12 RFC822.SIZE 23)",
    "UID FETCH" => "3 FETCH (UID 13 RFC822.SIZE 42)",
    "STORE" => "2 FETCH (FLAGS (\\Seen))",
    "UID STORE" => "3 FETCH (UID 13 FLAGS ())",
    "EXPUNGE" => "3 EXPUNGE",
    "UID EXPUNGE" => "2 EXPUNGE"
  }

  def transcript
    @sock.string.lines.drop(1).map(&:chomp)
  end

  private

  def tcp_socket(host, port)
    ReplayStream.new(+"* OK Ready\r\n")
  end

  def start_receiver_thread
    Thread.current
  end

  def get_tagged_response(tag, cmd, timeout = nil)
    if (line = REPLIES[cmd])
      response = @parser.parse("* #{line}\r\n")
      record_untagged_response(response)
      @response_handlers.each { |handler| handler.call(response) }
    end
    @tagged_responses[tag] = @parser.parse("#{tag} OK done\r\n")
    super
  end
end

client = MemoryIMAP.new("mail.invalid", port: 1143, open_timeout: 2, idle_response_timeout: 1,
                        max_non_synchronizing_literal: 1024)
client.max_response_size = 8192
p [:configuration, client.host, client.port, client.open_timeout, client.idle_response_timeout,
   client.config.class, client.max_response_size, client.greeting.name, client.inspect.include?("mail.invalid:1143")]
p [:features, client.capabilities_cached?, client.capability, client.capabilities_cached?,
   client.capable?("idle"), client.capability?("missing")]
client.clear_cached_capabilities
p [:refresh, client.capabilities_cached?, client.capabilities, client.id, client.enable("CONDSTORE")]
events = []
handler = proc { |reply| events << [reply.name, reply.data] }
client.add_response_handler(handler)
p [:handlers, client.response_handlers.size, client.noop.name, events]
client.remove_response_handler(handler)
p [:responses, client.response_handlers.size, client.responses("exists"),
   client.extract_responses("EXISTS") { |n| n > 1 }, client.clear_responses("EXISTS")]
begin
  client.idle_done
rescue Net::IMAP::Error => e
  p [:inactive, e.class]
end
p [:idle, client.idle(0) { |event| events << event.name }.name, client.response_handlers.size]
p [:mailboxes, client.create("Drafts").name, client.rename("Drafts", "In Progress").name,
   client.subscribe("Inbox").name, client.unsubscribe("Inbox").name, client.delete("In Progress").name]
p [:lists, client.list("", "*").map(&:name), client.lsub("", "*").map(&:name),
   client.xlist("", "*").map(&:name), client.namespace.personal.map(&:delim)]
p [:status, client.status("Inbox", ["MESSAGES", "UNSEEN"]), client.getquotaroot("Inbox").first.quotaroots,
   client.getquota("root").first.usage, client.setquota("root", 200).name]
p [:acl, client.getacl("Inbox").map(&:rights), client.setacl("Inbox", "reader", "lr").name]
p [:examine, client.examine("Inbox").name, client.connection_state.to_sym,
   client.unselect.name, client.connection_state.to_sym]
p [:select, client.select("Inbox", condstore: true).name, client.check.name, client.append("Inbox", "test").name]
p [:find, client.search(["ALL"]).to_a, client.uid_search(["UNSEEN"]).to_a]
p [:sort, client.sort(["DATE"], ["ALL"], "UTF-8"), client.uid_sort(["DATE"], ["ALL"], "UTF-8")]
p [:threads, client.thread("REFERENCES", ["ALL"], "UTF-8").map(&:seqno),
   client.uid_thread("REFERENCES", ["ALL"], "UTF-8").map(&:seqno)]
p [:read, client.fetch(2, ["UID", "RFC822.SIZE"]).first.attr,
   client.uid_fetch(13, "RFC822.SIZE").first.attr]
p [:flags, client.store(2, "+FLAGS", [:Seen]).first.attr, client.uid_store(13, "-FLAGS", [:Seen]).first.attr]
p [:copy, client.copy(2, "Archive").name, client.uid_copy(13, "Archive").name]
p [:move, client.move(2..3, "Archive").name, client.uid_move([12, 13], "Archive").name]
p [:expunge, client.expunge, client.uid_expunge(12), client.close.name]
p [:done, client.logout.name, client.disconnected?]
client.disconnect
p [:closed, client.disconnected?, client.connection_state.to_sym, client.transcript]
other = MemoryIMAP.new("mail.invalid")
other.logout!
p [:logout, other.disconnected?, other.transcript]
