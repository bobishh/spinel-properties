# targets: IRB::FileInputMethod#close IRB::FileInputMethod#encoding IRB::FileInputMethod#eof? IRB::FileInputMethod#gets IRB::FileInputMethod#inspect IRB::FileInputMethod.open IRB::InputMethod#gets IRB::InputMethod#inspect IRB::InputMethod#prompt IRB::InputMethod#prompt= IRB::InputMethod#prompting? IRB::InputMethod#readable_after_eof? IRB::InputMethod#support_history_saving? IRB::InputMethod#winsize
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
i = IRB::InputMethod.new
i.prompt = ">"
p [i.inspect, i.prompt, i.prompting?, i.readable_after_eof?, i.support_history_saving?, i.winsize]
begin
  i.gets
rescue NotImplementedError => e
  p e.class
end
File.write("case.txt", "one\ntwo")
IRB::FileInputMethod.open("case.txt") do |f|
  p [f.inspect, f.encoding.is_a?(Encoding), f.eof?, f.gets, f.gets, f.gets, f.eof?]
  f.close
  p f.eof?
end
