# targets: Reline::Core::DialogProc#context Reline::Core::DialogProc#context= Reline::Core::DialogProc#dialog_proc Reline::Core::DialogProc#dialog_proc= Reline::Core::DialogProc.[] Reline::Core::DialogProc.inspect Reline::Core::DialogProc.keyword_init? Reline::Core::DialogProc.members Reline::Core::DialogProc.new
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
k = Reline::Core::DialogProc
p [:type, k.inspect, k.members, k.keyword_init?]
x = k.new
y = k[:completion, ["ctx"]]
p [:empty, x.to_a]
x.dialog_proc = :completion
x.context = ["ctx"]
p [:assigned, x.dialog_proc, x.context, x == y]
