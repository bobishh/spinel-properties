# targets: IO.default_console_size
require "io/console/size"
ENV["LINES"] = "17"
ENV["COLUMNS"] = "81"
p IO.default_console_size
ENV["LINES"] = "0"
ENV["COLUMNS"] = "invalid"
p IO.default_console_size
