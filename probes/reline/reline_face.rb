# targets: Reline::Face.[] Reline::Face.config Reline::Face.configs Reline::Face.force_truecolor Reline::Face.load_initial_configs Reline::Face.reset_to_initial_configs Reline::Face.truecolor?
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
k = Reline::Face
k.load_initial_configs
k.config(:local) { |f| f.define(:alert, foreground: :red) }
p [:local, k.configs.key?(:local), k[:local][:alert]]
k.force_truecolor
p [:color, k.truecolor?]
k.reset_to_initial_configs
p [:reset, k[:local].nil?, k.configs.key?(:default)]
