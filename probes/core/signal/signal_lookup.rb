# targets: Signal.list Signal.signame
signals = Signal.list
p [:lookup, signals.key?("TERM"), Signal.signame(signals.fetch("TERM")), Signal.signame(999_999)]
begin
  Signal.signame(nil)
rescue TypeError => e
  p [:invalid, e.class]
end
