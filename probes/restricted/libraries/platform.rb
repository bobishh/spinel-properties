# targets: Tempfile#ioctl Tempfile#console_mode= Tempfile#check_winsize_changed Tempfile#pressed?
require "io/console"
require "tempfile"
file = Tempfile.new("console", ".")
begin
  raise if file.tty?
  begin
    file.ioctl(:FIONREAD) # outcome TypeError
    raise "symbol accepted as device command"
  rescue TypeError => e
    p [:command, e.class]
  end
  begin
    file.console_mode = nil # outcome TypeError
    raise "nil accepted as console mode"
  rescue TypeError => e
    p [:mode, e.class]
  end
  begin
    file.check_winsize_changed # outcome NotImplementedError
    raise "unexpected support"
  rescue NotImplementedError => e
    p [:size_change, e.class]
  end
  begin
    file.pressed?(65) # outcome NotImplementedError
    raise "unexpected support"
  rescue NotImplementedError => e
    p [:key, e.class]
  end
ensure
  file.close!
end
