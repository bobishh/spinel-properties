# targets: File.utime File.lutime File.atime File.mtime File.ctime File.birthtime File#atime File#mtime File#ctime File#birthtime
File.write("data", "")
File.symlink("data", "link")
a = Time.at(1000000000)
b = Time.at(1000000500)
p [:set, File.utime(a, b, "data"), File.lutime(b, a, "link")]
p [:target, File.atime("data").to_i, File.mtime("data").to_i, File.ctime("data").is_a?(Time)]
p [:link, File.lstat("link").mtime.to_i]
File.open("data") do |f|
  p [:handle, f.atime.to_i, f.mtime.to_i, f.ctime == File.ctime("data")]
  begin
    p [:birth, f.birthtime == File.birthtime("data")]
  rescue NotImplementedError => e
    p [:birth, e.class]
  end
end
