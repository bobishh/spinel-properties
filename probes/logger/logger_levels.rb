# targets: Logger#debug! Logger#info! Logger#warn! Logger#error! Logger#fatal! Logger#debug? Logger#info? Logger#warn? Logger#error? Logger#fatal? Logger#level Logger#level= Logger#sev_threshold Logger#sev_threshold= Logger#with_level Logger::Severity.coerce
require "logger"
require "stringio"
l = Logger.new(StringIO.new)
l.debug!
p [:debug, l.debug?, l.level]
l.info!
p [:info, l.info?, l.debug?, l.level]
l.warn!
p [:warn, l.warn?, l.info?, l.level]
l.error!
p [:error, l.error?, l.warn?, l.level]
l.fatal!
p [:fatal, l.fatal?, l.error?, l.level]
l.level = :warn
p [:threshold, l.sev_threshold, Logger::Severity.coerce("Warn")]
l.sev_threshold = :info
begin
  l.with_level(:fatal) { p [:override, l.level]; raise "stop" }
rescue RuntimeError => e
  p [:restore, e.message, l.level]
end
begin
  Logger::Severity.coerce(:missing)
rescue ArgumentError => e
  p [:invalid, e.class]
end
