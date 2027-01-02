# targets: Kernel.caller Kernel.caller_locations
def frame_probe
  p [:first, Kernel.caller(0, 1).first.include?("frame_probe"), Kernel.caller_locations(0, 1).first.base_label]
  p [:empty, Kernel.caller(0, 0), Kernel.caller_locations(0, 0), Kernel.caller(9999), Kernel.caller_locations(9999)]
  begin
    Kernel.caller(-1)
  rescue ArgumentError => e
    p [:invalid, e.class]
  end
end
frame_probe
