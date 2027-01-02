# targets: Pathname#make_link Pathname#make_symlink Pathname#readlink Pathname#lstat Pathname#stat Pathname#rename Pathname#delete Pathname#unlink
require "pathname"
x = Pathname.new("x")
y = Pathname.new("y")
s = Pathname.new("s")
x.write("ab")
p [:links, y.make_link(x), s.make_symlink(x)]
p [:follow, s.readlink, s.lstat.ftype, s.stat.ftype]
p [:move, x.rename("z"), s.exist?, s.symlink?, y.read]
p [:delete, s.delete, y.unlink, y.exist?]
begin
  s.unlink
rescue Errno::ENOENT => e
  p [:again, e.class]
end
