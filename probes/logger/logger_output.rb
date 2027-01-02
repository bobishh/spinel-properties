# targets: Logger#<< Logger#add Logger#close Logger#datetime_format Logger#datetime_format= Logger#debug Logger#error Logger#fatal Logger#formatter Logger#formatter= Logger#info Logger#log Logger#progname Logger#progname= Logger#reopen Logger#unknown Logger#warn
require "logger"
require "stringio"
a = StringIO.new
b = StringIO.new
l = Logger.new(a, level: :info)
l.progname = "probe"
l.datetime_format = "%Y"
l.formatter = proc { |sev, time, prog, msg| [sev, prog, msg].join("|") + "\n" }
p [:config, l.formatter.class, l.datetime_format, l.progname]
l.debug { raise "suppressed" }
l.info("i")
l.warn("context") { "w" }
l.error("e")
l.fatal("f")
l.unknown("u")
l << "raw"
l.reopen(b)
l.add(Logger::INFO, "add")
l.log(Logger::WARN, "log")
l.close
p [:sinks, a.string, b.string, a.closed?, b.closed?]
