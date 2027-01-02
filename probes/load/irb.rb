ENV["HOME"] = Dir.pwd
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["TERM"] = "dumb"
require "irb"
puts :loaded
