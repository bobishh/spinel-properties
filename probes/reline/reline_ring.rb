# targets: Reline::KillRing#append Reline::KillRing#each Reline::KillRing#process Reline::KillRing#yank Reline::KillRing#yank_pop Reline::KillRing::RingBuffer#<< Reline::KillRing::RingBuffer#empty? Reline::KillRing::RingBuffer#head Reline::KillRing::RingBuffer#size Reline::KillRing::RingPoint#== Reline::KillRing::RingPoint#backward Reline::KillRing::RingPoint#backward= Reline::KillRing::RingPoint#forward Reline::KillRing::RingPoint#forward= Reline::KillRing::RingPoint#str Reline::KillRing::RingPoint#str= Reline::KillRing::RingPoint.[] Reline::KillRing::RingPoint.inspect Reline::KillRing::RingPoint.keyword_init? Reline::KillRing::RingPoint.members Reline::KillRing::RingPoint.new
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
k = Reline::KillRing::RingPoint
p [:type, k.inspect, k.members, k.keyword_init?]
a = k.new("a")
b = k["b"]
a.forward = b
a.backward = b
a.str = "same"
p [:links, a.forward.str, a.backward.str, a == a, a == k["same"]]
ring = Reline::KillRing::RingBuffer.new(2)
p [:empty, ring.empty?, ring.size]
ring << a
ring << b
ring << k["c"]
p [:full, ring.head.str, ring.size, ring.head.backward.str]
hist = Reline::KillRing.new(2)
p [:none, hist.yank, hist.yank_pop]
hist.append("x")
hist.append("y", true)
hist.process
hist.process
hist.append("z")
seen = []
hist.each { |s| seen << s }
p [:entries, seen, hist.yank, hist.yank_pop, hist.yank_pop]
