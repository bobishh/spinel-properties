# targets: Reline::KeyActor::Base#add Reline::KeyActor::Base#add_mappings Reline::KeyActor::Base#clear Reline::KeyActor::Base#get Reline::KeyActor::Base#matching? Reline::KeyActor::Composite#get Reline::KeyActor::Composite#matching? Reline::KeyStroke#encoding Reline::KeyStroke#expand Reline::KeyStroke#match_status Reline::KeyStroke#encoding=
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
base = Reline::KeyActor::Base.new
base.add_mappings([:first])
base.add([1,2], :x)
both = Reline::KeyActor::Composite.new([base])
p [:bound, base.get([0]), base.matching?([1]), both.get([1,2]), both.matching?([1])]
base.clear
p [:clear, both.get([1,2])]
s = Reline::KeyStroke.new(Reline::Config.new, Encoding::UTF_8)
s.encoding = Encoding::UTF_8
p [:encoding, s.encoding.name]
[[97],[27],[195],[195,169]].each { |a| p [:key, a, s.match_status(a), s.expand(a)] }
