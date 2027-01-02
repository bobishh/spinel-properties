# targets: File.chown File#chown File.lchown File.lchmod
name = "metadata"
File.open(name, "wx") do |f|
  f.write("data")
  p [:unchanged, f.chown(nil, nil), File.chown(-1, -1, name), File.lchown(nil, nil, name)]
  p [:mode, File.lchmod(0600, name), f.stat.mode & 0777]
end
p [:empty, File.chown(nil, nil), File.lchown(-1, -1), File.lchmod(0600)]
File.unlink(name)
begin
  File.lchown(nil, nil, name)
rescue Errno::ENOENT => e
  p [:absent, e.class]
end
