# targets: Net::IMAP::BodyTypeBasic#media_subtype Net::IMAP::BodyTypeBasic#multipart? Net::IMAP::BodyTypeMessage#media_subtype Net::IMAP::BodyTypeMessage#multipart? Net::IMAP::BodyTypeMultipart#media_subtype Net::IMAP::BodyTypeMultipart#multipart? Net::IMAP::BodyTypeText#media_subtype Net::IMAP::BodyTypeText#multipart? Net::IMAP::MailboxQuota#quota_root Net::IMAP::ThreadMember#to_sequence_set
require "net/imap"
k = Net::IMAP
[k::BodyTypeMessage.new("MESSAGE","A"), k::BodyTypeBasic.new("B","C"), k::BodyTypeText.new("TEXT","PLAIN"), k::BodyTypeMultipart.new("MULTIPART","MIXED")].each do |part|
  p [:body, part.media_subtype, part.multipart?]
end
p [:quota, k::MailboxQuota.new("box", 0, 20).quota_root]
item = k::ThreadMember.new(2, [k::ThreadMember.new(3, [])])
p [:thread, item.to_sequence_set.to_s]
