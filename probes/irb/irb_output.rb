# targets: IRB::OutputMethod#parse_printf_format IRB::OutputMethod#pp IRB::OutputMethod#ppx IRB::OutputMethod#print IRB::OutputMethod#printf IRB::OutputMethod#printn IRB::OutputMethod#puts IRB::StdioOutputMethod#print
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
require "irb/output-method"
begin
  IRB::OutputMethod.new.print("abstract")
rescue NotImplementedError => e
  p e.class
end
o = IRB::StdioOutputMethod.new
o.print("plain\n")
o.printn("a","b")
o.printf("%02d\n", 3)
o.puts([1, 2], "end")
o.pp(:foo, [nil, 2])
o.ppx("=> ", "x")
begin
  p o.parse_printf_format("%%I", [])
rescue NoMethodError => e
  p [e.class, e.name]
end
