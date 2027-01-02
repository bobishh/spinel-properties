# targets: Reline::History#<< Reline::History#[] Reline::History#[]= Reline::History#concat Reline::History#delete_at Reline::History#push Reline::History#to_s
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
c = Reline::Config.new
c.history_size = 3
h = Reline::History.new(c)
h << "one"
h.push("two","three")
h.concat(["four"])
p [:drop, h.to_s, h[0], h[-1], h[0..-1]]
h[0] = "changed"
p [:delete, h.delete_at(-1), h.to_a]
c.history_size = 0
h << "ignored"
p [:disabled, h.to_a]
