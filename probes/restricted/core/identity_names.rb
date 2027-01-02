# targets: Process::UID.from_name Process::GID.from_name
# Numeric values pass through without consulting the user or group database.
p [:numeric, Process::UID.from_name(17), Process::GID.from_name(23)]
begin
  Process::UID.from_name("a\0b")
rescue ArgumentError => e
  p [:uid_name, e.class]
end
begin
  Process::GID.from_name("a\0b")
rescue ArgumentError => e
  p [:gid_name, e.class]
end
