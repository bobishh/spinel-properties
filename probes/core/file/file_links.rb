# targets: File.link File.lstat File.stat File.symlink File.readlink File.delete File.rename File.unlink
File.write("a", "abc")
p [:links, File.link("a", "b"), File.symlink("a", "s"), File.readlink("s")]
p [:follow, File.stat("s").ftype, File.lstat("s").ftype]
p [:rename, File.rename("a", "c"), File.exist?("s"), File.read("b")]
begin
  File.stat("s")
rescue Errno::ENOENT => e
  p [:dangling, e.class]
end
p [:unlink, File.unlink("s"), File.delete("b", "c")]
begin
  File.unlink("s")
rescue Errno::ENOENT => e
  p [:again, e.class]
end
