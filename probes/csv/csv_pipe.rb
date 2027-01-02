# targets: CSV#fcntl CSV#reopen
require "csv"
require "fcntl"
File.open("data.csv","wx") { |io| io.puts "left,right" }
IO.pipe do |reader,writer|
  writer.close
  csv=CSV.new(reader)
  p [:flags,csv.fcntl(Fcntl::F_GETFD)&Fcntl::FD_CLOEXEC]
  csv.reopen("data.csv","r")
  p [:fields,csv.shift]
end
