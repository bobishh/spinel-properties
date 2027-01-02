# targets: OptionParser#load
require "optparse"
o = OptionParser.new
seen = []
o.on("--name=N") { |s| seen << s }
p [:missing, o.load("missing_probe.opts")]
File.write("probe.opts", "--name=first\n--name=last\n")
p [:loaded, o.load("probe.opts"), seen]
