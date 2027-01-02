# targets: Net::IMAP.decode_date Net::IMAP.decode_datetime Net::IMAP.decode_time Net::IMAP.decode_utf7 Net::IMAP.encode_date Net::IMAP.encode_datetime Net::IMAP.encode_time Net::IMAP.encode_utf7 Net::IMAP.format_date Net::IMAP.format_datetime Net::IMAP.format_time Net::IMAP.parse_date Net::IMAP.parse_datetime Net::IMAP.parse_time
require "net/imap"
require "date"
k = Net::IMAP
d = Date.new(2024, 2, 29)
t = Time.utc(2024, 2, 29, 1, 2, 3)
p [:date, k.format_date(d), k.encode_date(d), k.parse_date("29-Feb-2024").to_s, k.decode_date("29-Feb-2024").to_s]
p [:format, k.format_time(t), k.format_datetime(t.to_datetime), k.encode_time(t), k.encode_datetime(t.to_datetime)]
text = "29-Feb-2024 01:02:03 +0000"
p [:parse, k.parse_time(text).to_i, k.decode_time(text).to_i, k.parse_datetime(text).to_s, k.decode_datetime(text).to_s]
["", "A&B", "東京"].each do |value|
  encoded = k.encode_utf7(value)
  p [:mailbox, encoded, k.decode_utf7(encoded)]
end
