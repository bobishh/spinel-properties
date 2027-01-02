# targets: File.path File.realpath File.realdirpath
Dir.mkdir("box")
File.write("box/item", "")
File.symlink("box", "link")
p [:path, File.path("a//./b"), File.path("")]
p [:follow, File.realpath("link/item") == File.realpath("./box/item")]
p [:absent, File.realdirpath("new", "link") == File.realpath("box") + "/new"]
begin
  File.realpath("link/new")
rescue Errno::ENOENT => e
  p [:missing, e.class]
end
begin
  File.path("a\0b")
rescue ArgumentError => e
  p [:nul, e.class]
end
