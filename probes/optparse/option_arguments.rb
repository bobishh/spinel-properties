# targets: OptionParser#getopts OptionParser.getopts OptionParser::Arguable#getopts OptionParser::Arguable#options OptionParser::Arguable#options= OptionParser::Arguable#order! OptionParser::Arguable#parse! OptionParser::Arguable#permute! OptionParser::Arguable.extend_object
require "optparse"
p [:direct, OptionParser.getopts(["-a", "-b2"], "ab:")]
p [:keywords, OptionParser.new.getopts(["--foo"], "", "foo", "bar")]
a = ["-x", "tail"]
OptionParser::Arguable.extend_object(a)
p [:argv, a.getopts("x"), a]
a.options = OptionParser.new
seen = []
a.options.on("-q") { seen << :q }
a.replace(["-q", "tail", "-q"])
p [:order, a.order!, seen]
p [:permute, a.permute!, seen]
a.replace(["-q", "--", "-q"])
p [:parse, a.parse!, seen]
