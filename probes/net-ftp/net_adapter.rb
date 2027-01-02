# targets: Net::ReadAdapter#<< Net::ReadAdapter#inspect Net::ReadTimeout#io Net::ReadTimeout#message Net::WriteAdapter#<< Net::WriteAdapter#inspect Net::WriteAdapter#print Net::WriteAdapter#printf Net::WriteAdapter#puts Net::WriteAdapter#write Net::WriteTimeout#io Net::WriteTimeout#message
require "net/ftp"
s = +""
read = Net::ReadAdapter.new(proc { |piece| s << piece })
read << "ab"
read << ""
p [:input, read.inspect, s]
write = Net::WriteAdapter.new(proc { |piece| s << piece })
write << "a"
write.print("b")
write.printf("%02d", 3)
write.puts("c")
write.write("d")
p [:output, write.inspect.include?("WriteAdapter"), s]
[Net::ReadTimeout.new, Net::WriteTimeout.new].each do |err|
  p [:error, err.class, err.io, err.message]
end
