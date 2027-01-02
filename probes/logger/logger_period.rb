# targets: Logger::Period.next_rotate_time Logger::Period.previous_period_end
require "logger"
now = Time.local(2024, 2, 29, 12)
[:daily, :monthly, :weekly, :now, :bad].each do |mode|
  begin
    p [mode, Logger::Period.previous_period_end(now, mode).strftime("%F %T"), Logger::Period.next_rotate_time(now, mode).strftime("%F %T")]
  rescue ArgumentError => e
    p [mode, e.class]
  end
end
