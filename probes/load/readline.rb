ENV["HOME"] = Dir.pwd
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["TERM"] = "dumb"
require "readline"
puts :loaded
