# targets: SignalException#signm SignalException#signo SystemExit#status SystemExit#success? SystemCallError#errno SystemCallError.===
[0, 7, true, false].each do |value|
  e = SystemExit.new(value)
  p [:status, value, e.status, e.success?]
end
signal = SignalException.new("TERM")
p [:signal, signal.signm, signal.signo == SignalException.new(signal.signo).signo]
begin
  SignalException.new("BAD_SIGNAL")
rescue ArgumentError => e
  p [:unknown, e.class]
end
[SystemCallError.new("bad"), SystemCallError.new("absent", Errno::ENOENT::Errno), RuntimeError.new].each do |err|
  p [:system, err.class, SystemCallError === err, err.respond_to?(:errno) && err.errno]
end
