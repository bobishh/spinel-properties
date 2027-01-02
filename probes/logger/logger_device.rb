# targets: Logger::LogDevice#close Logger::LogDevice#dev Logger::LogDevice#filename Logger::LogDevice#reopen Logger::LogDevice#write
require "logger"
require "stringio"
a = StringIO.new
b = StringIO.new
dev = Logger::LogDevice.new(a)
p [:origin, dev.filename, dev.dev.equal?(a), dev.reopen.equal?(dev)]
dev.write("first")
dev.reopen(b)
dev.write("")
dev.write("last")
dev.close
p [:sinks, a.string, b.string, a.closed?, b.closed?]
