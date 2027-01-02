# targets: Pathname#atime Pathname#mtime Pathname#ctime Pathname#birthtime Pathname#utime Pathname#lutime
require "pathname"
x = Pathname.new("x")
s = Pathname.new("s")
x.write("")
s.make_symlink(x)
a = Time.at(1000000000)
b = Time.at(1000000100)
p [:changed, x.utime(a, b), s.lutime(b, a)]
p [:dates, x.atime.to_i, x.mtime.to_i, s.lstat.mtime.to_i, x.ctime.is_a?(Time)]
begin
  p [:birth, x.birthtime == s.birthtime]
rescue NotImplementedError => e
  p [:birth, e.class]
end
