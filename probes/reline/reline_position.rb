# targets: Reline::CursorPos#x Reline::CursorPos#x= Reline::CursorPos#y Reline::CursorPos#y= Reline::CursorPos.[] Reline::CursorPos.inspect Reline::CursorPos.keyword_init? Reline::CursorPos.members Reline::CursorPos.new
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
k = Reline::CursorPos
p [:type, k.inspect, k.members, k.keyword_init?]
x = k.new
y = k[5, 7]
p [:empty, x.to_a]
x.x = 5
x.y = 7
p [:assigned, x.x, x.y, x == y]
