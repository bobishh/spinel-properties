# targets: Reline::Key#char Reline::Key#char= Reline::Key#match? Reline::Key#method_symbol Reline::Key#method_symbol= Reline::Key#unused_boolean Reline::Key#unused_boolean= Reline::Key.[] Reline::Key.inspect Reline::Key.keyword_init? Reline::Key.members Reline::Key.new
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
k = Reline::Key
p [:type, k.inspect, k.members, k.keyword_init?]
x = k.new
y = k["x", :abc, false]
p [:empty, x.to_a]
x.char = "x"
x.method_symbol = :abc
x.unused_boolean = false
p [:assigned, x.char, x.method_symbol, x.unused_boolean, x == y]
p [:match, x.match?(:abc), x.match?(:other)]
