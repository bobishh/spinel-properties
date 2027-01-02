# targets: Net::InternetMessageIO#each_list_item Net::InternetMessageIO#each_message_chunk Net::InternetMessageIO#write_message Net::InternetMessageIO#write_message_by_block
require "net/ftp"
require "stringio"
input = Net::InternetMessageIO.new(StringIO.new("a\r\n..b\r\n.\r\nfirst\r\n.\r\n"))
items = []
input.each_message_chunk { |s| items << s }
input.each_list_item { |s| items << s }
p [:read, items]
dest = StringIO.new
out = Net::InternetMessageIO.new(dest)
p [:message, out.write_message("a\n.b"), dest.string.dup]
p [:block, out.write_message_by_block { |w| w << "a\n" }, dest.string]
