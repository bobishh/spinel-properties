# targets: Pathname.pwd Pathname.getwd Pathname#realpath Pathname#realdirpath Pathname#expand_path
require "pathname"
Dir.mkdir("x")
File.symlink("x", "s")
base = Pathname.pwd
s = Pathname.new("./s")
p [:real, Pathname.getwd == base, s.realpath == base / "x", s.expand_path == base / "s"]
missing = s / "missing"
p [:leaf, missing.realdirpath == base / "x/missing"]
begin
  missing.realpath
rescue Errno::ENOENT => e
  p [:absent, e.class]
end
