# targets: Encoding.default_external Encoding.default_external= Encoding.default_internal Encoding.default_internal=
p [:initial, Encoding.default_external, Encoding.default_internal]
Encoding.default_external = "BINARY"
Encoding.default_internal = Encoding::UTF_8
p [:changed, Encoding.default_external, Encoding.default_internal, Encoding.find("external"), Encoding.find("internal")]
Encoding.default_internal = nil
p [:cleared, Encoding.default_external, Encoding.default_internal]
begin
  Encoding.default_external = nil
  p [:invalid_external, Encoding.default_external]
rescue ArgumentError => e
  p [:invalid_external, e.class, Encoding.default_external]
end
begin
  Encoding.default_internal = "unknown-charset"
  p [:invalid_internal, Encoding.default_internal]
rescue ArgumentError => e
  p [:invalid_internal, e.class, Encoding.default_internal]
end
