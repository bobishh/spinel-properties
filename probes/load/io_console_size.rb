ENV["HOME"] = Dir.pwd
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["TERM"] = "dumb"
require "io/console/size"
puts :loaded
