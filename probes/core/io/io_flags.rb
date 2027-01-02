# targets: IO#autoclose= IO#autoclose? IO#close_on_exec= IO#close_on_exec? IO#timeout IO#timeout=
File.open("x", "w") do |io|
  p [:initial, io.autoclose?, io.close_on_exec?, io.timeout]
  io.autoclose = false
  io.close_on_exec = true
  io.timeout = 0.25
  p [:changed, io.autoclose?, io.close_on_exec?, io.timeout]
  io.autoclose = true
  io.timeout = nil
  p [:restore, io.autoclose?, io.timeout]
end
