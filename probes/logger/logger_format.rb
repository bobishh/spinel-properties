# targets: Logger::Formatter#call Logger::Formatter#datetime_format Logger::Formatter#datetime_format=
require "logger"
f = Logger::Formatter.new
f.datetime_format = "%Y-%m-%d"
time = Time.utc(2024, 2, 29)
p [:date, f.datetime_format]
["note", nil, RuntimeError.new("problem")].each do |message|
  text = f.call("INFO", time, "test", message)
  p [:line, text.include?("2024-02-29"), text.split(" -- ").last]
end
