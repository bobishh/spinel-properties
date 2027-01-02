# targets: Reline#eof? Reline.eof?
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
class Probe
  include Reline
end
p [:before, Reline.eof?, Probe.new.eof?]
Reline.line_editor.input_key(Reline::Key.new(nil,nil))
p [:after, Reline.eof?, Probe.new.eof?]
