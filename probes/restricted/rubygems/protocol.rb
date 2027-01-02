# targets: Gem::Net::BufferedIO#write Gem::Net::BufferedIO#<< Gem::Net::BufferedIO#writeline Gem::Net::BufferedIO#readuntil Gem::Net::BufferedIO#readline Gem::Net::BufferedIO#read Gem::Net::BufferedIO#read_all Gem::Net::InternetMessageIO#write_message Gem::Net::InternetMessageIO#write_message_by_block Gem::Net::WriteAdapter#puts Gem::Net::InternetMessageIO#each_message_chunk Gem::Net::InternetMessageIO#each_list_item Gem::Net::WriteAdapter#write Gem::Net::WriteAdapter#print Gem::Net::WriteAdapter#<< Gem::Net::WriteAdapter#printf Gem::Net::WriteAdapter#inspect Gem::Net::ReadAdapter#<< Gem::Net::ReadAdapter#inspect Gem::Net::ReadTimeout#io Gem::Net::ReadTimeout#message Gem::Net::WriteTimeout#io Gem::Net::WriteTimeout#message
require "rubygems"
require "rubygems/vendored_net_http"
require "stringio"
buf = StringIO.new
io = Gem::Net::BufferedIO.new(buf)
io.write("first|","next")
io << " line"
io.writeline("!")
io.write("123end")
buf.rewind
p io.readuntil("|"),io.readline,io.read(3),io.read_all
s = StringIO.new
msg = Gem::Net::InternetMessageIO.new(s)
p msg.write_message("line\n.dot\n")
p msg.write_message_by_block { |writer| writer.puts("second") }
p s.string
msg = Gem::Net::InternetMessageIO.new(StringIO.new("..x\r\n.\r\ny\r\n.\r\n"))
msg.each_message_chunk { |chunk| p chunk }
msg.each_list_item { |item| p item }
out = StringIO.new
adapter = Gem::Net::WriteAdapter.new(out.method(:write))
adapter.write("A")
adapter.print("B")
adapter << "C"
adapter.printf("-%d",1)
adapter.puts("end")
p out.string,adapter.inspect.include?("WriteAdapter")
reader = Gem::Net::ReadAdapter.new(proc { |str| out.write(str.upcase) })
reader << "read"
p reader.inspect.include?("ReadAdapter"),out.string
[Gem::Net::ReadTimeout.new("input"),Gem::Net::WriteTimeout.new("output")].each do |err|
  p err.io,err.message
end
