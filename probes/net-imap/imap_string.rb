# targets: Net::IMAP::PartialRange#formatted Net::IMAP::QuotedString#formatted Net::IMAP::RawText#formatted Net::IMAP::StringFormatter.literal_or_literal8 Net::IMAP::StringFormatter.nstring Net::IMAP::StringFormatter.string Net::IMAP::StringFormatter.valid_nstring? Net::IMAP::StringFormatter.valid_string?
require "net/imap"
k = Net::IMAP::StringFormatter
["", "a b", "a\nb"].each do |s|
  p [:format, k.valid_string?(s), k.valid_nstring?(s), k.string(s).class, k.nstring(s).class, k.literal_or_literal8(s).class]
end
p [:nil, k.valid_nstring?(nil), k.nstring(nil).class]
p [:raw, Net::IMAP::RawText.new(data: "text").formatted, Net::IMAP::QuotedString.new(data: "a b").formatted]
p [:range, Net::IMAP::PartialRange.new(data: 1..5).formatted]
