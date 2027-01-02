# targets: Syslog::Logger#add Syslog::Logger#debug Syslog::Logger#debug? Syslog::Logger#error Syslog::Logger#error? Syslog::Logger#facility Syslog::Logger#facility= Syslog::Logger#fatal Syslog::Logger#fatal? Syslog::Logger#formatter Syslog::Logger#formatter= Syslog::Logger#info Syslog::Logger#info? Syslog::Logger#level Syslog::Logger#level= Syslog::Logger#unknown Syslog::Logger#unknown? Syslog::Logger#warn Syslog::Logger#warn? Syslog::Logger.make_methods Syslog::Logger.syslog Syslog::Logger.syslog= Syslog::Logger::Formatter#call
require "syslog/logger"
class LocalSink
  def log(level,format,message)
    p [level,format,message]
  end
end
k=Syslog::Logger
sink=LocalSink.new
k.syslog=sink
raise unless k.syslog.equal?(sink)
k.make_methods(:debug)
log=k.new("example",Syslog::LOG_USER)
log.level=Logger::WARN
log.facility=Syslog::LOG_LOCAL0
log.formatter=k::Formatter.new
p [log.level,log.facility,log.formatter.call(0,Time.at(0),"sample","ok\n")]
p [log.debug?,log.info?,log.warn?,log.error?,log.fatal?,log.unknown?]
p [log.debug("filtered"),log.info("filtered"),log.warn{"block"},log.error("oops"),log.fatal("fatal"),log.unknown("unknown"),log.add(nil,"other")]
